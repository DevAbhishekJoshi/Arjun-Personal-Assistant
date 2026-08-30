import * as Notifications from 'expo-notifications';
import * as SecureStore from 'expo-secure-store';
import { Platform } from 'react-native';

const LAST_DIGEST_KEY = 'last_digest_sent';
const DIGEST_INTERVAL_MS = 24 * 60 * 60 * 1000; // 24 hours

Notifications.setNotificationHandler({
    handleNotification: async () => ({
        shouldShowAlert: true,
        shouldPlaySound: true,
        shouldSetBadge: false,
        shouldShowBanner: true,
        shouldShowList: true,
    }),
});

export async function requestNotificationPermission(): Promise<boolean> {
    if (Platform.OS === 'web') return false;
    const { status: existing } = await Notifications.getPermissionsAsync();
    if (existing === 'granted') return true;
    const { status } = await Notifications.requestPermissionsAsync();
    return status === 'granted';
}

// ── #1 Transaction alert ────────────────────────────────────────────────────

export async function sendTransactionAlert(
    saved: number,
    previews: Array<{ merchant?: string | null; amount: number; type: string }>
): Promise<void> {
    if (saved === 0) return;

    const lines = previews
        .filter((t) => t.type === 'debit')
        .slice(0, 3)
        .map((t) => `₹${t.amount.toFixed(0)} at ${t.merchant ?? 'Unknown'}`)
        .join(', ');

    const body = lines
        ? `${lines}${saved > 3 ? ` +${saved - 3} more` : ''}`
        : `${saved} new transaction${saved > 1 ? 's' : ''} recorded`;

    await Notifications.scheduleNotificationAsync({
        content: {
            title: `${saved} new transaction${saved > 1 ? 's' : ''} synced`,
            body,
            data: { type: 'transaction_alert' },
        },
        trigger: null, // immediate
    });
}

// ── #3 Budget alert ─────────────────────────────────────────────────────────

export async function sendBudgetAlert(
    category: string,
    spent: number,
    limit: number
): Promise<void> {
    const pct = Math.round((spent / limit) * 100);
    const over = spent > limit;

    await Notifications.scheduleNotificationAsync({
        content: {
            title: over
                ? `${category} budget exceeded`
                : `${category} budget at ${pct}%`,
            body: over
                ? `You've spent ₹${spent.toFixed(0)} — ₹${(spent - limit).toFixed(0)} over your ₹${limit.toFixed(0)} limit.`
                : `₹${spent.toFixed(0)} of ₹${limit.toFixed(0)} spent this month.`,
            data: { type: 'budget_alert', category },
        },
        trigger: null,
    });
}

// ── #4 Daily digest ──────────────────────────────────────────────────────────

export async function isDigestDue(): Promise<boolean> {
    try {
        const stored = await SecureStore.getItemAsync(LAST_DIGEST_KEY);
        const last = stored ? parseInt(stored, 10) : 0;
        return Date.now() - last >= DIGEST_INTERVAL_MS;
    } catch {
        return false;
    }
}

export async function sendDailyDigest(summary: {
    total_spent: number;
    total_credited: number;
    transaction_count: number;
    by_category: Array<{ category: string; total: number }>;
}): Promise<void> {
    const top = summary.by_category[0];
    const topLine = top ? ` Top category: ${top.category} ₹${top.total.toFixed(0)}.` : '';

    await Notifications.scheduleNotificationAsync({
        content: {
            title: `Today's spending summary`,
            body: `₹${summary.total_spent.toFixed(0)} spent across ${summary.transaction_count} transaction${summary.transaction_count !== 1 ? 's' : ''}.${topLine}`,
            data: { type: 'daily_digest' },
        },
        trigger: null,
    });

    await SecureStore.setItemAsync(LAST_DIGEST_KEY, String(Date.now()));
}

// ── #5 Jasmine insight ───────────────────────────────────────────────────────

const AREA_LABELS: Record<string, string> = {
    sleep_energy: 'sleep & energy',
    work_patterns: 'work patterns',
    social_life: 'social life',
    mood_stress: 'mood & stress',
};

export async function sendInsightNotification(insight: {
    id: number;
    area: string;
    insight_text: string;
}): Promise<void> {
    const areaLabel = AREA_LABELS[insight.area] ?? insight.area;
    const preview = insight.insight_text.length > 80
        ? insight.insight_text.slice(0, 77) + '...'
        : insight.insight_text;

    await Notifications.scheduleNotificationAsync({
        content: {
            title: `Jasmine noticed something about your ${areaLabel}`,
            body: preview,
            data: { type: 'jasmine_insight', insight_id: insight.id, insight_text: insight.insight_text, area: insight.area },
        },
        trigger: null,
    });
}
