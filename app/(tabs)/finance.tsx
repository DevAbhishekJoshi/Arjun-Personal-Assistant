import React, { useState, useEffect, useCallback } from 'react';
import {
  StyleSheet,
  View,
  Text,
  ScrollView,
  ActivityIndicator,
  TouchableOpacity,
  RefreshControl,
  PermissionsAndroid,
  Platform,
  Linking,
  Modal,
  TextInput,
  Alert,
} from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors } from '@/constants/Colors';
import { useColorScheme } from '@/hooks/useColorScheme';
import {
  getSpendingSummary,
  getTransactions,
  getBudgets,
  upsertBudget,
  deleteBudget,
  patchTransaction,
  SpendingSummary,
  Transaction,
  BudgetResponse,
} from '@/services/financeApi';
import { triggerSmsSyncNow } from '@/tasks/smsSyncTask';

const PERIODS = [
  { label: '7D', days: 7 },
  { label: '30D', days: 30 },
  { label: '90D', days: 90 },
];

const CATEGORY_ICONS: Record<string, string> = {
  Food: 'fast-food',
  Transport: 'car',
  Shopping: 'bag',
  Entertainment: 'game-controller',
  Health: 'medkit',
  Utilities: 'flash',
  Other: 'ellipsis-horizontal-circle',
};

const CATEGORY_COLORS: Record<string, string> = {
  Food: '#FF6B6B',
  Transport: '#4ECDC4',
  Shopping: '#45B7D1',
  Entertainment: '#96CEB4',
  Health: '#88D8B0',
  Utilities: '#FFAD60',
  Other: '#A8A8A8',
};

function formatRs(amount: number): string {
  if (amount >= 100000) return `₹${(amount / 100000).toFixed(1)}L`;
  if (amount >= 1000) return `₹${(amount / 1000).toFixed(1)}K`;
  return `₹${amount.toFixed(0)}`;
}

function formatDate(isoString: string): string {
  const d = new Date(isoString);
  return d.toLocaleDateString('en-IN', { day: '2-digit', month: 'short' });
}

const ALL_CATEGORIES = ['Food', 'Transport', 'Shopping', 'Entertainment', 'Health', 'Utilities', 'Other'];

function TxRow({
  tx, isLast, onPress, colors, isDark, subText,
}: {
  tx: Transaction;
  isLast: boolean;
  onPress: (tx: Transaction) => void;
  colors: any;
  isDark: boolean;
  subText: string;
}) {
  const isDebit = tx.type === 'debit';
  const catColor = CATEGORY_COLORS[tx.category] ?? '#A8A8A8';
  const iconName = (CATEGORY_ICONS[tx.category] ?? 'ellipsis-horizontal-circle') as any;
  return (
    <TouchableOpacity
      style={[
        styles.txRow,
        !isLast && { borderBottomWidth: StyleSheet.hairlineWidth, borderBottomColor: isDark ? '#333' : '#E5E5EA' },
      ]}
      onPress={() => onPress(tx)}
      activeOpacity={0.7}
    >
      <View style={[styles.txIcon, { backgroundColor: catColor + '22' }]}>
        <Ionicons name={iconName} size={18} color={catColor} />
      </View>
      <View style={styles.txInfo}>
        <View style={{ flexDirection: 'row', alignItems: 'center', gap: 4 }}>
          <Text style={[styles.txMerchant, { color: colors.text }]} numberOfLines={1}>
            {tx.merchant || tx.bank || 'Unknown'}
          </Text>
          {tx.manually_edited && (
            <Ionicons name="pencil" size={10} color={subText} />
          )}
        </View>
        <Text style={[styles.txMeta, { color: subText }]} numberOfLines={1}>
          {tx.category} · {formatDate(tx.transaction_date)}{tx.notes ? ` · ${tx.notes}` : ''}
        </Text>
      </View>
      <Text style={[styles.txAmount, { color: isDebit ? '#FF6B6B' : '#30D158' }]}>
        {isDebit ? '-' : '+'}₹{tx.amount.toFixed(0)}
      </Text>
    </TouchableOpacity>
  );
}

export default function FinanceScreen() {
  const colorScheme = useColorScheme();
  const colors = Colors[colorScheme ?? 'light'];
  const isDark = colorScheme === 'dark';

  const [selectedDays, setSelectedDays] = useState(30);
  const [summary, setSummary] = useState<SpendingSummary | null>(null);
  const [transactions, setTransactions] = useState<Transaction[]>([]);
  const [loading, setLoading] = useState(true);
  const [refreshing, setRefreshing] = useState(false);
  const [syncing, setSyncing] = useState(false);
  const [syncResult, setSyncResult] = useState<string | null>(null);
  const [smsPermission, setSmsPermission] = useState<'granted' | 'denied' | 'never_ask_again' | 'unknown'>('unknown');
  const [error, setError] = useState<string | null>(null);
  const [selectedCategory, setSelectedCategory] = useState<string | null>(null);
  const [categoryTxs, setCategoryTxs] = useState<Transaction[]>([]);
  const [categoryTxsLoading, setCategoryTxsLoading] = useState(false);
  const [budgets, setBudgets] = useState<BudgetResponse[]>([]);
  const [budgetCategory, setBudgetCategory] = useState<string | null>(null);
  const [budgetInput, setBudgetInput] = useState('');
  const [budgetSaving, setBudgetSaving] = useState(false);
  const [editingTx, setEditingTx] = useState<Transaction | null>(null);
  const [editCategory, setEditCategory] = useState('');
  const [editMerchant, setEditMerchant] = useState('');
  const [editNotes, setEditNotes] = useState('');
  const [editSaving, setEditSaving] = useState(false);

  const load = useCallback(async (days: number) => {
    setError(null);
    try {
      const [summaryData, txData, budgetsData] = await Promise.all([
        getSpendingSummary(days),
        getTransactions({ days, limit: 20 }),
        getBudgets(),
      ]);
      setSummary(summaryData);
      setTransactions(txData.transactions);
      setBudgets(budgetsData.budgets);
    } catch (e: any) {
      setError(e.message || 'Failed to load finance data');
    }
  }, []);

  // Check permission status on mount (Android only)
  useEffect(() => {
    if (Platform.OS !== 'android') {
      setSmsPermission('granted');
      return;
    }
    PermissionsAndroid.check(PermissionsAndroid.PERMISSIONS.READ_SMS)
      .then((granted) => {
        console.log('[Finance] READ_SMS check on mount:', granted);
        setSmsPermission(granted ? 'granted' : 'denied');
      })
      .catch((e) => {
        console.warn('[Finance] Permission check failed:', e);
        setSmsPermission('denied');
      });
  }, []);

  useEffect(() => {
    setLoading(true);
    load(selectedDays).finally(() => setLoading(false));
  }, [selectedDays, load]);

  const openEditTx = (tx: Transaction) => {
    setEditingTx(tx);
    setEditCategory(tx.category);
    setEditMerchant(tx.merchant ?? '');
    setEditNotes(tx.notes ?? '');
  };

  const handleSaveTx = async () => {
    if (!editingTx) return;
    setEditSaving(true);
    try {
      const updated = await patchTransaction(editingTx.id, {
        category: editCategory,
        merchant: editMerchant || undefined,
        notes: editNotes || undefined,
      });
      const apply = (list: Transaction[]) =>
        list.map((t) => (t.id === updated.id ? updated : t));
      setTransactions(apply);
      setCategoryTxs(apply);
      setEditingTx(null);
    } catch (e: any) {
      Alert.alert('Error', e.message || 'Failed to save changes');
    } finally {
      setEditSaving(false);
    }
  };

  const openBudgetModal = (category: string) => {
    const existing = budgets.find((b) => b.category === category);
    setBudgetInput(existing ? String(existing.monthly_limit) : '');
    setBudgetCategory(category);
  };

  const handleSaveBudget = async () => {
    if (!budgetCategory) return;
    const limit = parseFloat(budgetInput);
    if (isNaN(limit) || limit <= 0) {
      Alert.alert('Invalid amount', 'Please enter a valid monthly limit.');
      return;
    }
    setBudgetSaving(true);
    try {
      const updated = await upsertBudget(budgetCategory, limit);
      setBudgets((prev) => {
        const idx = prev.findIndex((b) => b.category === budgetCategory);
        return idx >= 0 ? prev.map((b, i) => (i === idx ? updated : b)) : [...prev, updated];
      });
      setBudgetCategory(null);
    } catch (e: any) {
      Alert.alert('Error', e.message || 'Failed to save budget');
    } finally {
      setBudgetSaving(false);
    }
  };

  const handleDeleteBudget = async (category: string) => {
    try {
      await deleteBudget(category);
      setBudgets((prev) => prev.filter((b) => b.category !== category));
    } catch (e: any) {
      Alert.alert('Error', e.message || 'Failed to delete budget');
    }
  };

  useEffect(() => {
    if (!selectedCategory) return;
    setCategoryTxsLoading(true);
    getTransactions({ days: selectedDays, category: selectedCategory, limit: 100 })
      .then((res) => setCategoryTxs(res.transactions))
      .catch(() => setCategoryTxs([]))
      .finally(() => setCategoryTxsLoading(false));
  }, [selectedCategory, selectedDays]);

  const handleRefresh = async () => {
    setRefreshing(true);
    await load(selectedDays);
    setRefreshing(false);
  };

  const requestSmsPermission = async (): Promise<'granted' | 'denied' | 'never_ask_again'> => {
    try {
      console.log('[Finance] Requesting READ_SMS permission…');
      const result = await PermissionsAndroid.request(
        PermissionsAndroid.PERMISSIONS.READ_SMS,
        {
          title: 'Allow SMS Access',
          message:
            'Arjun reads your bank messages to automatically track expenses. ' +
            'Only transaction details are saved — no personal messages.',
          buttonPositive: 'Allow',
          buttonNegative: 'Not now',
        }
      );
      console.log('[Finance] Permission result:', result);
      if (result === PermissionsAndroid.RESULTS.GRANTED) {
        setSmsPermission('granted');
        return 'granted';
      }
      if (result === PermissionsAndroid.RESULTS.NEVER_ASK_AGAIN) {
        setSmsPermission('never_ask_again');
        return 'never_ask_again';
      }
      setSmsPermission('denied');
      return 'denied';
    } catch (e) {
      console.warn('[Finance] Permission request threw:', e);
      return 'denied';
    }
  };

  const handleSync = async () => {
    console.log('[Finance] Sync tapped, smsPermission=', smsPermission);
    setSyncing(true);
    setSyncResult(null);
    try {
      if (Platform.OS === 'android') {
        // Always request — if already granted Android returns 'granted' immediately without a dialog
        const permResult = await requestSmsPermission();
        if (permResult === 'never_ask_again') {
          setSyncResult('Opening Settings — enable SMS permission and come back');
          Linking.openSettings();
          return;
        }
        if (permResult === 'denied') {
          setSyncResult('SMS permission is required to sync');
          return;
        }
      }
      await triggerSmsSyncNow();
      await load(selectedDays);
      setSyncResult('Sync complete');
    } catch (e: any) {
      console.error('[Finance] Sync error:', e);
      setSyncResult(e.message || 'Sync failed');
    } finally {
      setSyncing(false);
      setTimeout(() => setSyncResult(null), 4000);
    }
  };

  const cardBg = isDark ? '#1C1C1E' : '#F2F2F7';
  const subText = isDark ? '#8E8E93' : '#6C6C70';

  if (loading) {
    return (
      <SafeAreaView style={[styles.container, { backgroundColor: colors.background }]}>
        <View style={styles.center}>
          <ActivityIndicator size="large" color={colors.tint} />
        </View>
      </SafeAreaView>
    );
  }

  if (error) {
    return (
      <SafeAreaView style={[styles.container, { backgroundColor: colors.background }]}>
        <View style={styles.center}>
          <Ionicons name="alert-circle-outline" size={48} color={colors.icon} />
          <Text style={[styles.errorText, { color: colors.text }]}>{error}</Text>
          <TouchableOpacity
            style={[styles.retryBtn, { backgroundColor: colors.tint }]}
            onPress={() => { setLoading(true); load(selectedDays).finally(() => setLoading(false)); }}
          >
            <Text style={styles.retryBtnText}>Retry</Text>
          </TouchableOpacity>
        </View>
      </SafeAreaView>
    );
  }

  const maxCategorySpend = summary?.by_category[0]?.total ?? 1;

  return (
    <SafeAreaView style={[styles.container, { backgroundColor: colors.background }]}>
      {/* Header */}
      <View style={styles.header}>
        <View style={styles.titleRow}>
          <Text style={[styles.title, { color: colors.text }]}>Finance</Text>
          <TouchableOpacity
            style={[styles.syncBtn, { backgroundColor: syncing ? (isDark ? '#2A2A2A' : '#E5E5EA') : colors.tint }]}
            onPress={handleSync}
            disabled={syncing}
          >
            {syncing ? (
              <ActivityIndicator size="small" color={colors.tint} />
            ) : (
              <Ionicons name="sync" size={16} color="#FFF" />
            )}
            <Text style={[styles.syncBtnText, { color: syncing ? colors.text : '#FFF' }]}>
              {syncing ? 'Syncing…' : 'Sync SMS'}
            </Text>
          </TouchableOpacity>
        </View>
        {syncResult && (
          <Text style={[styles.syncResult, { color: syncResult.includes('fail') || syncResult.includes('Fail') ? '#FF6B6B' : '#30D158' }]}>
            {syncResult}
          </Text>
        )}
        {/* Period selector */}
        <View style={styles.periodRow}>
          {PERIODS.map((p) => (
            <TouchableOpacity
              key={p.days}
              style={[
                styles.periodChip,
                { backgroundColor: selectedDays === p.days ? colors.tint : (isDark ? '#2A2A2A' : '#E5E5EA') },
              ]}
              onPress={() => setSelectedDays(p.days)}
            >
              <Text style={[styles.periodText, { color: selectedDays === p.days ? '#FFF' : colors.text }]}>
                {p.label}
              </Text>
            </TouchableOpacity>
          ))}
        </View>
      </View>

      {/* Permission banner */}
      {Platform.OS === 'android' && smsPermission !== 'granted' && smsPermission !== 'unknown' && (
        <TouchableOpacity
          style={[styles.permBanner, { backgroundColor: isDark ? '#2C2008' : '#FFF3CD' }]}
          onPress={smsPermission === 'never_ask_again' ? Linking.openSettings : requestSmsPermission}
          activeOpacity={0.8}
        >
          <Ionicons name="lock-closed-outline" size={18} color="#F59E0B" />
          <View style={styles.permBannerText}>
            <Text style={[styles.permBannerTitle, { color: isDark ? '#FDE68A' : '#92400E' }]}>
              {smsPermission === 'never_ask_again' ? 'SMS access blocked' : 'SMS permission needed'}
            </Text>
            <Text style={[styles.permBannerSub, { color: isDark ? '#CA8A04' : '#B45309' }]}>
              {smsPermission === 'never_ask_again'
                ? 'Tap to open Settings → Permissions → SMS and allow access.'
                : 'Tap to allow Arjun to read bank messages and auto-track expenses.'}
            </Text>
          </View>
          <Ionicons name="chevron-forward" size={16} color="#F59E0B" />
        </TouchableOpacity>
      )}

      <ScrollView
        style={styles.scroll}
        contentContainerStyle={styles.scrollContent}
        showsVerticalScrollIndicator={false}
        refreshControl={
          <RefreshControl refreshing={refreshing} onRefresh={handleRefresh} tintColor={colors.tint} colors={[colors.tint]} />
        }
      >
        {/* Summary cards */}
        <View style={styles.summaryRow}>
          <View style={[styles.summaryCard, { backgroundColor: cardBg }]}>
            <Text style={[styles.summaryLabel, { color: subText }]}>Spent</Text>
            <Text style={[styles.summaryAmount, { color: '#FF6B6B' }]}>
              {formatRs(summary?.total_spent ?? 0)}
            </Text>
            <Text style={[styles.summaryCount, { color: subText }]}>
              {summary?.transaction_count ?? 0} txns
            </Text>
          </View>
          <View style={[styles.summaryCard, { backgroundColor: cardBg }]}>
            <Text style={[styles.summaryLabel, { color: subText }]}>Received</Text>
            <Text style={[styles.summaryAmount, { color: '#30D158' }]}>
              {formatRs(summary?.total_credited ?? 0)}
            </Text>
            <Text style={[styles.summaryCount, { color: subText }]}>last {selectedDays} days</Text>
          </View>
        </View>

        {/* Category breakdown */}
        {summary && summary.by_category.length > 0 && (
          <View style={[styles.section, { backgroundColor: cardBg }]}>
            <Text style={[styles.sectionTitle, { color: colors.text }]}>By Category</Text>
            {summary.by_category.map((cat) => {
              const barPct = maxCategorySpend > 0 ? cat.total / maxCategorySpend : 0;
              const catColor = CATEGORY_COLORS[cat.category] ?? '#A8A8A8';
              const iconName = (CATEGORY_ICONS[cat.category] ?? 'ellipsis-horizontal-circle') as any;
              return (
                <TouchableOpacity
                  key={cat.category}
                  style={styles.catRow}
                  onPress={() => setSelectedCategory(cat.category)}
                  activeOpacity={0.7}
                >
                  <View style={[styles.catIcon, { backgroundColor: catColor + '22' }]}>
                    <Ionicons name={iconName} size={16} color={catColor} />
                  </View>
                  <View style={styles.catInfo}>
                    <View style={styles.catLabelRow}>
                      <Text style={[styles.catName, { color: colors.text }]}>{cat.category}</Text>
                      <View style={styles.catRight}>
                        <Text style={[styles.catAmount, { color: colors.text }]}>{formatRs(cat.total)}</Text>
                        <Ionicons name="chevron-forward" size={14} color={subText} />
                      </View>
                    </View>
                    <View style={[styles.barTrack, { backgroundColor: isDark ? '#333' : '#E5E5EA' }]}>
                      <View style={[styles.barFill, { width: `${barPct * 100}%`, backgroundColor: catColor }]} />
                    </View>
                    <Text style={[styles.catCount, { color: subText }]}>{cat.count} transactions</Text>
                  </View>
                </TouchableOpacity>
              );
            })}
          </View>
        )}

        {/* Monthly budgets */}
        {summary && summary.by_category.length > 0 && (
          <View style={[styles.section, { backgroundColor: cardBg }]}>
            <Text style={[styles.sectionTitle, { color: colors.text }]}>Monthly Budgets</Text>
            {summary.by_category.map((cat) => {
              const budget = budgets.find((b) => b.category === cat.category);
              const catColor = CATEGORY_COLORS[cat.category] ?? '#A8A8A8';
              const iconName = (CATEGORY_ICONS[cat.category] ?? 'ellipsis-horizontal-circle') as any;
              const pct = budget ? Math.min(budget.percent_used / 100, 1) : 0;
              const isOver = budget ? budget.percent_used >= 100 : false;
              const isWarning = budget ? budget.percent_used >= 80 : false;
              const barColor = isOver ? '#FF6B6B' : isWarning ? '#FFAD60' : catColor;
              return (
                <TouchableOpacity
                  key={cat.category}
                  style={styles.budgetRow}
                  onPress={() => openBudgetModal(cat.category)}
                  activeOpacity={0.7}
                >
                  <View style={[styles.catIcon, { backgroundColor: catColor + '22' }]}>
                    <Ionicons name={iconName} size={16} color={catColor} />
                  </View>
                  <View style={styles.catInfo}>
                    <View style={styles.catLabelRow}>
                      <Text style={[styles.catName, { color: colors.text }]}>{cat.category}</Text>
                      <View style={styles.catRight}>
                        {budget ? (
                          <Text style={[styles.catAmount, { color: isOver ? '#FF6B6B' : colors.text }]}>
                            {formatRs(budget.spent_this_month)} / {formatRs(budget.monthly_limit)}
                          </Text>
                        ) : (
                          <Text style={[styles.setBudgetText, { color: colors.tint }]}>Set limit</Text>
                        )}
                        <Ionicons name="pencil-outline" size={13} color={subText} />
                      </View>
                    </View>
                    {budget && (
                      <>
                        <View style={[styles.barTrack, { backgroundColor: isDark ? '#333' : '#E5E5EA' }]}>
                          <View style={[styles.barFill, { width: `${pct * 100}%`, backgroundColor: barColor }]} />
                        </View>
                        <Text style={[styles.catCount, { color: isOver ? '#FF6B6B' : isWarning ? '#FFAD60' : subText }]}>
                          {isOver ? `Over budget by ${formatRs(budget.spent_this_month - budget.monthly_limit)}` : `${budget.percent_used.toFixed(0)}% used`}
                        </Text>
                      </>
                    )}
                  </View>
                </TouchableOpacity>
              );
            })}
          </View>
        )}

        {/* Top merchants */}
        {summary && summary.top_merchants.length > 0 && (
          <View style={[styles.section, { backgroundColor: cardBg }]}>
            <Text style={[styles.sectionTitle, { color: colors.text }]}>Top Merchants</Text>
            {summary.top_merchants.slice(0, 5).map((m, i) => (
              <View key={m.merchant} style={styles.merchantRow}>
                <View style={[styles.merchantRank, { backgroundColor: isDark ? '#333' : '#E5E5EA' }]}>
                  <Text style={[styles.merchantRankText, { color: subText }]}>{i + 1}</Text>
                </View>
                <Text style={[styles.merchantName, { color: colors.text }]} numberOfLines={1}>
                  {m.merchant}
                </Text>
                <Text style={[styles.merchantAmount, { color: colors.text }]}>{formatRs(m.total)}</Text>
              </View>
            ))}
          </View>
        )}

        {/* Recent transactions */}
        {transactions.length > 0 && (
          <View style={[styles.section, { backgroundColor: cardBg }]}>
            <Text style={[styles.sectionTitle, { color: colors.text }]}>Recent Transactions</Text>
            {transactions.map((tx, idx) => (
              <TxRow
                key={tx.id}
                tx={tx}
                isLast={idx === transactions.length - 1}
                onPress={openEditTx}
                colors={colors}
                isDark={isDark}
                subText={subText}
              />
            ))}
          </View>
        )}

        {/* Empty state */}
        {!summary?.transaction_count && transactions.length === 0 && (
          <View style={styles.emptyContainer}>
            <Ionicons name="wallet-outline" size={64} color={colors.icon} style={{ opacity: 0.4 }} />
            <Text style={[styles.emptyText, { color: colors.icon }]}>No transactions yet</Text>
            <Text style={[styles.emptySubtext, { color: subText }]}>
              Grant SMS permission and Arjun will automatically read your bank messages.
            </Text>
          </View>
        )}
      </ScrollView>

      {/* Transaction edit modal */}
      <Modal
        visible={editingTx !== null}
        animationType="slide"
        presentationStyle="formSheet"
        onRequestClose={() => setEditingTx(null)}
      >
        <SafeAreaView style={[styles.modalContainer, { backgroundColor: colors.background }]}>
          <View style={styles.modalHeader}>
            <Text style={[styles.modalTitle, { color: colors.text }]}>Edit Transaction</Text>
            <TouchableOpacity onPress={() => setEditingTx(null)} hitSlop={{ top: 12, bottom: 12, left: 12, right: 12 }}>
              <Ionicons name="close-circle" size={28} color={subText} />
            </TouchableOpacity>
          </View>

          <ScrollView contentContainerStyle={styles.budgetModalBody}>
            {/* Merchant */}
            <View>
              <Text style={[styles.budgetInputLabel, { color: subText }]}>Merchant</Text>
              <TextInput
                style={[styles.editTextInput, { backgroundColor: cardBg, color: colors.text, borderColor: isDark ? '#444' : '#DDD' }]}
                value={editMerchant}
                onChangeText={setEditMerchant}
                placeholder="e.g. Blinkit, City Smoke Shop"
                placeholderTextColor={subText}
              />
            </View>

            {/* Category picker */}
            <View>
              <Text style={[styles.budgetInputLabel, { color: subText }]}>Category</Text>
              <View style={styles.categoryGrid}>
                {ALL_CATEGORIES.map((cat) => {
                  const selected = editCategory === cat;
                  const catColor = CATEGORY_COLORS[cat] ?? '#A8A8A8';
                  const iconName = (CATEGORY_ICONS[cat] ?? 'ellipsis-horizontal-circle') as any;
                  return (
                    <TouchableOpacity
                      key={cat}
                      style={[
                        styles.categoryChip,
                        { backgroundColor: selected ? catColor : (isDark ? '#2A2A2A' : '#F2F2F7'), borderColor: selected ? catColor : 'transparent' },
                      ]}
                      onPress={() => setEditCategory(cat)}
                    >
                      <Ionicons name={iconName} size={14} color={selected ? '#FFF' : catColor} />
                      <Text style={[styles.categoryChipText, { color: selected ? '#FFF' : colors.text }]}>{cat}</Text>
                    </TouchableOpacity>
                  );
                })}
              </View>
            </View>

            {/* Notes */}
            <View>
              <Text style={[styles.budgetInputLabel, { color: subText }]}>Notes</Text>
              <TextInput
                style={[styles.editTextInput, styles.notesInput, { backgroundColor: cardBg, color: colors.text, borderColor: isDark ? '#444' : '#DDD' }]}
                value={editNotes}
                onChangeText={setEditNotes}
                placeholder="e.g. Nicotine Gum, Cigarettes, HDMI Cable…"
                placeholderTextColor={subText}
                multiline
              />
            </View>

            <TouchableOpacity
              style={[styles.saveBudgetBtn, { backgroundColor: colors.tint, opacity: editSaving ? 0.6 : 1 }]}
              onPress={handleSaveTx}
              disabled={editSaving}
            >
              {editSaving
                ? <ActivityIndicator size="small" color="#FFF" />
                : <Text style={styles.saveBudgetBtnText}>Save Changes</Text>
              }
            </TouchableOpacity>
          </ScrollView>
        </SafeAreaView>
      </Modal>

      {/* Budget edit modal */}
      <Modal
        visible={budgetCategory !== null}
        animationType="slide"
        presentationStyle="formSheet"
        onRequestClose={() => setBudgetCategory(null)}
      >
        <SafeAreaView style={[styles.modalContainer, { backgroundColor: colors.background }]}>
          <View style={styles.modalHeader}>
            <View style={styles.modalTitleRow}>
              {budgetCategory && (
                <View style={[styles.catIcon, { backgroundColor: (CATEGORY_COLORS[budgetCategory] ?? '#A8A8A8') + '22' }]}>
                  <Ionicons
                    name={(CATEGORY_ICONS[budgetCategory] ?? 'ellipsis-horizontal-circle') as any}
                    size={18}
                    color={CATEGORY_COLORS[budgetCategory] ?? '#A8A8A8'}
                  />
                </View>
              )}
              <Text style={[styles.modalTitle, { color: colors.text }]}>{budgetCategory} Budget</Text>
            </View>
            <TouchableOpacity onPress={() => setBudgetCategory(null)} hitSlop={{ top: 12, bottom: 12, left: 12, right: 12 }}>
              <Ionicons name="close-circle" size={28} color={subText} />
            </TouchableOpacity>
          </View>

          <View style={styles.budgetModalBody}>
            <Text style={[styles.budgetInputLabel, { color: subText }]}>Monthly limit (₹)</Text>
            <TextInput
              style={[styles.budgetTextInput, { backgroundColor: cardBg, color: colors.text, borderColor: isDark ? '#444' : '#DDD' }]}
              value={budgetInput}
              onChangeText={setBudgetInput}
              keyboardType="numeric"
              placeholder="e.g. 5000"
              placeholderTextColor={subText}
              autoFocus
            />
            <TouchableOpacity
              style={[styles.saveBudgetBtn, { backgroundColor: colors.tint, opacity: budgetSaving ? 0.6 : 1 }]}
              onPress={handleSaveBudget}
              disabled={budgetSaving}
            >
              {budgetSaving
                ? <ActivityIndicator size="small" color="#FFF" />
                : <Text style={styles.saveBudgetBtnText}>Save Budget</Text>
              }
            </TouchableOpacity>
            {budgetCategory && budgets.find((b) => b.category === budgetCategory) && (
              <TouchableOpacity
                style={styles.deleteBudgetBtn}
                onPress={() => { handleDeleteBudget(budgetCategory); setBudgetCategory(null); }}
              >
                <Text style={styles.deleteBudgetBtnText}>Remove Budget</Text>
              </TouchableOpacity>
            )}
          </View>
        </SafeAreaView>
      </Modal>

      {/* Category drill-down modal */}
      <Modal
        visible={selectedCategory !== null}
        animationType="slide"
        presentationStyle="pageSheet"
        onRequestClose={() => setSelectedCategory(null)}
      >
        <SafeAreaView style={[styles.modalContainer, { backgroundColor: colors.background }]}>
          {/* Modal header */}
          <View style={styles.modalHeader}>
            <View style={styles.modalTitleRow}>
              {selectedCategory && (
                <View style={[styles.catIcon, { backgroundColor: (CATEGORY_COLORS[selectedCategory] ?? '#A8A8A8') + '22' }]}>
                  <Ionicons
                    name={(CATEGORY_ICONS[selectedCategory] ?? 'ellipsis-horizontal-circle') as any}
                    size={18}
                    color={CATEGORY_COLORS[selectedCategory] ?? '#A8A8A8'}
                  />
                </View>
              )}
              <Text style={[styles.modalTitle, { color: colors.text }]}>{selectedCategory}</Text>
            </View>
            <TouchableOpacity onPress={() => setSelectedCategory(null)} hitSlop={{ top: 12, bottom: 12, left: 12, right: 12 }}>
              <Ionicons name="close-circle" size={28} color={subText} />
            </TouchableOpacity>
          </View>

          {categoryTxsLoading ? (
            <View style={styles.center}>
              <ActivityIndicator size="large" color={colors.tint} />
            </View>
          ) : categoryTxs.length === 0 ? (
            <View style={styles.center}>
              <Text style={[styles.emptyText, { color: colors.icon }]}>No transactions</Text>
            </View>
          ) : (
            <ScrollView contentContainerStyle={styles.modalScroll}>
              {/* Category total */}
              <View style={[styles.modalSummaryRow, { backgroundColor: cardBg }]}>
                <View>
                  <Text style={[styles.summaryLabel, { color: subText }]}>Total spent</Text>
                  <Text style={[styles.summaryAmount, { color: CATEGORY_COLORS[selectedCategory ?? ''] ?? colors.text }]}>
                    {formatRs(categoryTxs.reduce((s, t) => s + (t.type === 'debit' ? t.amount : 0), 0))}
                  </Text>
                </View>
                <View style={{ alignItems: 'flex-end' }}>
                  <Text style={[styles.summaryLabel, { color: subText }]}>Transactions</Text>
                  <Text style={[styles.summaryAmount, { color: colors.text }]}>{categoryTxs.length}</Text>
                </View>
              </View>

              {/* Transaction list */}
              <View style={[styles.section, { backgroundColor: cardBg }]}>
                {categoryTxs.map((tx, idx) => (
                  <TxRow
                    key={tx.id}
                    tx={tx}
                    isLast={idx === categoryTxs.length - 1}
                    onPress={openEditTx}
                    colors={colors}
                    isDark={isDark}
                    subText={subText}
                  />
                ))}
              </View>
            </ScrollView>
          )}
        </SafeAreaView>
      </Modal>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1 },
  center: { flex: 1, justifyContent: 'center', alignItems: 'center', padding: 24, gap: 16 },
  errorText: { fontSize: 15, textAlign: 'center' },
  retryBtn: { paddingHorizontal: 24, paddingVertical: 10, borderRadius: 8 },
  retryBtnText: { color: '#FFF', fontWeight: '600', fontSize: 15 },

  header: { paddingHorizontal: 16, paddingTop: 8, paddingBottom: 12 },
  titleRow: { flexDirection: 'row', alignItems: 'center', justifyContent: 'space-between', marginBottom: 12 },
  title: { fontSize: 28, fontWeight: '700' },
  syncBtn: { flexDirection: 'row', alignItems: 'center', gap: 6, paddingHorizontal: 14, paddingVertical: 8, borderRadius: 20 },
  syncBtnText: { fontSize: 13, fontWeight: '600' },
  syncResult: { fontSize: 13, fontWeight: '500', marginBottom: 10, marginTop: -6 },
  periodRow: { flexDirection: 'row', gap: 8 },
  periodChip: { paddingHorizontal: 16, paddingVertical: 7, borderRadius: 20 },
  periodText: { fontSize: 13, fontWeight: '600' },

  scroll: { flex: 1 },
  scrollContent: { padding: 16, paddingTop: 0, gap: 12, paddingBottom: 32 },

  summaryRow: { flexDirection: 'row', gap: 12 },
  summaryCard: { flex: 1, borderRadius: 16, padding: 16, gap: 4 },
  summaryLabel: { fontSize: 12, fontWeight: '500', textTransform: 'uppercase', letterSpacing: 0.5 },
  summaryAmount: { fontSize: 24, fontWeight: '700' },
  summaryCount: { fontSize: 12 },

  section: { borderRadius: 16, padding: 16, gap: 12 },
  sectionTitle: { fontSize: 16, fontWeight: '600', marginBottom: 4 },

  catRow: { flexDirection: 'row', alignItems: 'flex-start', gap: 10 },
  catIcon: { width: 32, height: 32, borderRadius: 8, justifyContent: 'center', alignItems: 'center', marginTop: 2 },
  catInfo: { flex: 1, gap: 4 },
  catLabelRow: { flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center' },
  catRight: { flexDirection: 'row', alignItems: 'center', gap: 4 },
  catName: { fontSize: 14, fontWeight: '500' },
  catAmount: { fontSize: 14, fontWeight: '600' },
  barTrack: { height: 4, borderRadius: 2, overflow: 'hidden' },
  barFill: { height: 4, borderRadius: 2 },
  catCount: { fontSize: 11 },

  merchantRow: { flexDirection: 'row', alignItems: 'center', gap: 12 },
  merchantRank: { width: 28, height: 28, borderRadius: 14, justifyContent: 'center', alignItems: 'center' },
  merchantRankText: { fontSize: 12, fontWeight: '600' },
  merchantName: { flex: 1, fontSize: 14 },
  merchantAmount: { fontSize: 14, fontWeight: '600' },

  txRow: { flexDirection: 'row', alignItems: 'center', gap: 12, paddingVertical: 10 },
  txIcon: { width: 36, height: 36, borderRadius: 10, justifyContent: 'center', alignItems: 'center' },
  txInfo: { flex: 1 },
  txMerchant: { fontSize: 14, fontWeight: '500' },
  txMeta: { fontSize: 12, marginTop: 2 },
  txAmount: { fontSize: 15, fontWeight: '700' },

  emptyContainer: { alignItems: 'center', paddingVertical: 60, gap: 12 },
  emptyText: { fontSize: 18, fontWeight: '500' },
  emptySubtext: { fontSize: 14, textAlign: 'center', paddingHorizontal: 32 },

  permBanner: { flexDirection: 'row', alignItems: 'center', gap: 10, marginHorizontal: 16, marginBottom: 8, padding: 12, borderRadius: 12 },
  permBannerText: { flex: 1, gap: 2 },
  permBannerTitle: { fontSize: 13, fontWeight: '600' },
  permBannerSub: { fontSize: 12 },

  modalContainer: { flex: 1 },
  modalHeader: { flexDirection: 'row', alignItems: 'center', justifyContent: 'space-between', paddingHorizontal: 16, paddingVertical: 14, borderBottomWidth: StyleSheet.hairlineWidth, borderBottomColor: '#33333333' },
  modalTitleRow: { flexDirection: 'row', alignItems: 'center', gap: 10 },
  modalTitle: { fontSize: 20, fontWeight: '700' },
  modalScroll: { padding: 16, gap: 12 },
  modalSummaryRow: { flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center', borderRadius: 16, padding: 16 },

  editTextInput: { fontSize: 15, padding: 12, borderRadius: 10, borderWidth: 1 },
  notesInput: { minHeight: 80, textAlignVertical: 'top' },
  categoryGrid: { flexDirection: 'row', flexWrap: 'wrap', gap: 8 },
  categoryChip: { flexDirection: 'row', alignItems: 'center', gap: 5, paddingHorizontal: 12, paddingVertical: 7, borderRadius: 20, borderWidth: 1.5 },
  categoryChipText: { fontSize: 13, fontWeight: '500' },

  budgetRow: { flexDirection: 'row', alignItems: 'flex-start', gap: 10 },
  setBudgetText: { fontSize: 13, fontWeight: '500' },
  budgetModalBody: { padding: 24, gap: 16 },
  budgetInputLabel: { fontSize: 13, fontWeight: '500', textTransform: 'uppercase', letterSpacing: 0.5 },
  budgetTextInput: { fontSize: 22, fontWeight: '600', padding: 14, borderRadius: 12, borderWidth: 1 },
  saveBudgetBtn: { paddingVertical: 14, borderRadius: 12, alignItems: 'center' },
  saveBudgetBtnText: { color: '#FFF', fontSize: 16, fontWeight: '600' },
  deleteBudgetBtn: { alignItems: 'center', paddingVertical: 10 },
  deleteBudgetBtnText: { color: '#FF6B6B', fontSize: 15, fontWeight: '500' },
});
