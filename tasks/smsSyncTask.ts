import * as BackgroundTask from 'expo-background-task';
import * as SecureStore from 'expo-secure-store';
import { Platform, PermissionsAndroid } from 'react-native';
import { parseSmsMessages, getBudgets, SmsMessage } from '../services/financeApi';
import { sendTransactionAlert, sendBudgetAlert } from '../services/notificationsService';

export const SMS_SYNC_TASK = 'SMS_SYNC_TASK';
const LAST_SYNC_KEY = 'last_sms_sync';

const BANK_KEYWORDS = [
    'debited', 'credited', 'transaction', 'rs.', 'inr', 'upi',
    'a/c', 'acct', 'balance', 'spent', 'payment', 'transferred',
];
const BANK_SENDER_PATTERNS = [
    'hdfc', 'sbi', 'icici', 'axis', 'kotak', 'paytm', 'bank',
    'upi', 'npci', 'rbl', 'idbi', 'pnb', 'bob', 'canara', 'union',
];

function isBankSms(sender: string, body: string): boolean {
    const senderLower = sender.toLowerCase();
    const bodyLower = body.toLowerCase();
    return (
        BANK_SENDER_PATTERNS.some((p) => senderLower.includes(p)) ||
        BANK_KEYWORDS.some((k) => bodyLower.includes(k))
    );
}

async function getLastSyncTimestamp(): Promise<number> {
    try {
        const stored = await SecureStore.getItemAsync(LAST_SYNC_KEY);
        return stored ? parseInt(stored, 10) : 0;
    } catch {
        return 0;
    }
}

async function setLastSyncTimestamp(ts: number): Promise<void> {
    await SecureStore.setItemAsync(LAST_SYNC_KEY, String(ts));
}

async function runSmsSync(): Promise<BackgroundTask.BackgroundTaskResult> {
    if (Platform.OS !== 'android') {
        return BackgroundTask.BackgroundTaskResult.Success;
    }

    try {
        const lastSync = await getLastSyncTimestamp();
        const now = Date.now();

        // Check permission at call time
        const hasPerm = await PermissionsAndroid.check(PermissionsAndroid.PERMISSIONS.READ_SMS);
        console.log(`[SmsSyncTask] READ_SMS granted at sync time: ${hasPerm}`);
        if (!hasPerm) {
            console.warn('[SmsSyncTask] Missing READ_SMS permission — aborting sync');
            return BackgroundTask.BackgroundTaskResult.Failed;
        }

        // Dynamic import so iOS/web builds don't fail at module load time
        // eslint-disable-next-line @typescript-eslint/no-require-imports
        const mod = require('react-native-get-sms-android');
        const SmsAndroid = mod.default ?? mod;
        console.log(`[SmsSyncTask] SmsAndroid keys: ${Object.keys(mod).join(', ')}`);

        // No box filter — Samsung devices sometimes return 0 with box:'inbox'
        const NINETY_DAYS = 90 * 24 * 60 * 60 * 1000;
        const filter: Record<string, unknown> = {
            minDate: lastSync > 0 ? lastSync : now - NINETY_DAYS,
            maxDate: now,
        };
        console.log(`[SmsSyncTask] Filter: ${JSON.stringify(filter)}`);

        const allSms: Array<{ address: string; body: string; date: string }> =
            await new Promise((resolve, reject) => {
                SmsAndroid.list(
                    JSON.stringify(filter),
                    (fail: string) => reject(new Error(fail)),
                    (_count: number, smsList: string) => resolve(JSON.parse(smsList)),
                );
            });

        console.log(`[SmsSyncTask] Total SMS fetched: ${allSms.length}`);

        if (allSms.length === 0 && lastSync > 0) {
            // Previous sync saved a timestamp but Android returned nothing — stale window.
            // Reset so next sync does a full scan.
            await SecureStore.deleteItemAsync(LAST_SYNC_KEY);
            console.log('[SmsSyncTask] Stale lastSync detected — reset for full scan on next run');
            return BackgroundTask.BackgroundTaskResult.Success;
        }
        allSms.forEach((sms, i) => {
            console.log(`[SMS ${i + 1}] from=${sms.address} | ${sms.body}`);
        });

        const bankMessages: SmsMessage[] = allSms
            .filter((sms) => isBankSms(sms.address, sms.body))
            .map((sms) => ({
                body: sms.body,
                date: new Date(parseInt(sms.date, 10)).toISOString(),
            }));

        console.log(`[SmsSyncTask] Bank messages after filter: ${bankMessages.length}`);
        bankMessages.forEach((msg, i) => {
            console.log(`[Bank SMS ${i + 1}] date=${msg.date} | ${msg.body}`);
        });

        if (bankMessages.length === 0) {
            console.log('[SmsSyncTask] No bank messages to sync.');
            // Still advance the cursor — Android returned SMS, just none were bank-related.
            await setLastSyncTimestamp(now);
            return BackgroundTask.BackgroundTaskResult.Success;
        }

        // Cap per session so the first full scan doesn't fire dozens of Gemini batches
        const MAX_PER_SYNC = 100;
        const toSync = bankMessages.slice(0, MAX_PER_SYNC);
        if (bankMessages.length > MAX_PER_SYNC) {
            console.log(`[SmsSyncTask] Capping sync to ${MAX_PER_SYNC} of ${bankMessages.length} messages`);
        }

        const BATCH = 50;
        let totalSaved = 0;
        for (let i = 0; i < toSync.length; i += BATCH) {
            const result = await parseSmsMessages(toSync.slice(i, i + BATCH));
            totalSaved += result.saved;
        }

        // Advance cursor only after a successful parse
        await setLastSyncTimestamp(now);

        if (totalSaved > 0) {
            const previews = toSync.slice(0, 3).map((m) => {
                const amountMatch = m.body.match(/(?:rs\.?|inr)\s*([\d,]+(?:\.\d+)?)/i);
                const amount = amountMatch ? parseFloat(amountMatch[1].replace(/,/g, '')) : 0;
                const type = /credit/i.test(m.body) ? 'credit' : 'debit';
                const merchantMatch = m.body.match(/(?:at|to|from)\s+([A-Za-z0-9 &]+?)(?:\s+on|\s+for|\.|\n|$)/i);
                return { merchant: merchantMatch?.[1]?.trim() ?? null, amount, type };
            });
            await sendTransactionAlert(totalSaved, previews).catch(() => {});

            // Check budgets and alert if any category crossed 80% or 100%
            try {
                const { budgets } = await getBudgets();
                for (const b of budgets) {
                    if (b.percent_used >= 80) {
                        await sendBudgetAlert(b.category, b.spent_this_month, b.monthly_limit);
                    }
                }
            } catch {
                // Non-fatal — budget alerts are best-effort
            }
        }

        return BackgroundTask.BackgroundTaskResult.Success;
    } catch (err) {
        console.error('[SmsSyncTask] Error during sync:', err);
        return BackgroundTask.BackgroundTaskResult.Failed;
    }
}

// Background scheduling is intentionally disabled — expo-background-task requires
// deeper native integration. Manual sync via triggerSmsSyncNow() works fully.
export async function registerSmsSyncTask(): Promise<void> { /* no-op */ }
export async function unregisterSmsSyncTask(): Promise<void> { /* no-op */ }

/**
 * Trigger an immediate SMS sync (e.g. from the Sync button in the UI).
 */
export async function triggerSmsSyncNow(): Promise<void> {
    await runSmsSync();
}
