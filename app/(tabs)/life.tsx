import React, { useState, useMemo, useEffect, useCallback } from 'react';
import {
  StyleSheet,
  View,
  Text,
  ScrollView,
  TouchableOpacity,
  ActivityIndicator,
  RefreshControl,
  Platform,
  TextInput,
  Modal,
  Alert,
  Linking,
  PermissionsAndroid,
} from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors } from '@/constants/Colors';

// Hooks
import useProjects from '@/hooks/useProjects';
import useGoals from '@/hooks/useGoals';
import useRoutines from '@/hooks/useRoutines';

// Components
import ProjectCard from '@/components/projects/ProjectCard';
import GoalCard from '@/components/goals/GoalCard';

// Finance API & Sync Task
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
import { ProjectStatus, GoalStatus, GoalCategory } from '@/services/api';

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

const ALL_CATEGORIES = ['Food', 'Transport', 'Shopping', 'Entertainment', 'Health', 'Utilities', 'Other'];

export default function LifeScreen() {
  const [activeSubTab, setActiveSubTab] = useState<'projects' | 'goals' | 'finance'>('projects');
  const colors = Colors.dark; // Unified Stitch theme colors

  return (
    <SafeAreaView style={[styles.container, { backgroundColor: colors.background }]} edges={['top']}>
      {/* TopAppBar fixed at the top */}
      <View style={[styles.topAppBar, { backgroundColor: colors.surface, borderColor: colors.border }]}>
        <View style={styles.topAppBarLeft}>
          <View style={[styles.avatarWrapper, { backgroundColor: colors.surfaceContainer, borderColor: colors.border }]}>
            <Ionicons name="sparkles" size={16} color={colors.tertiary} />
          </View>
          <Text style={[styles.topAppBarTitle, { color: colors.text }]}>Jasmine</Text>
        </View>
        <TouchableOpacity
          style={[styles.gearButton, { backgroundColor: colors.surface, borderColor: colors.border }]}
          activeOpacity={0.7}
        >
          <Ionicons name="settings-sharp" size={18} color={colors.textMuted} />
        </TouchableOpacity>
      </View>

      {/* Main Content Area */}
      <View style={styles.contentFeed}>
        <View style={styles.feedHeader}>
          <Text style={[styles.feedTitle, { color: colors.text }]}>Life</Text>
          
          {/* Sub-tabs switcher pills */}
          <View style={styles.subTabsContainer}>
            {(['projects', 'goals', 'finance'] as const).map((tab) => {
              const isActive = activeSubTab === tab;
              const label = tab === 'projects' ? 'Projects' : tab === 'goals' ? 'Goals' : 'Finance';
              return (
                <TouchableOpacity
                  key={tab}
                  style={[
                    styles.subTabButton,
                    isActive 
                      ? { backgroundColor: colors.primary } 
                      : { backgroundColor: colors.surface, borderColor: colors.border, borderWidth: 1 }
                  ]}
                  onPress={() => setActiveSubTab(tab)}
                  activeOpacity={0.7}
                >
                  <Text
                    style={[
                      styles.subTabButtonText,
                      {
                        color: isActive ? '#020617' : colors.text,
                        fontWeight: isActive ? '600' : '500',
                      },
                    ]}
                  >
                    {label}
                  </Text>
                </TouchableOpacity>
              );
            })}
          </View>
        </View>

        {/* Tab Contents */}
        {activeSubTab === 'projects' && <ProjectsView colors={colors} />}
        {activeSubTab === 'goals' && <GoalsView colors={colors} />}
        {activeSubTab === 'finance' && <FinanceView colors={colors} />}
      </View>
    </SafeAreaView>
  );
}

// ============================================
// PROJECTS TAB VIEW
// ============================================
function ProjectsView({ colors }: { colors: any }) {
  const [statusFilter, setStatusFilter] = useState<ProjectStatus | undefined>(undefined);
  const [refreshing, setRefreshing] = useState(false);

  const { projects, loading, error, refresh } = useProjects({
    status: statusFilter,
    limit: 100,
  });

  const handleRefresh = async () => {
    setRefreshing(true);
    try {
      await refresh();
    } finally {
      setRefreshing(false);
    }
  };

  const statusFilters: Array<{ label: string; value: ProjectStatus | undefined }> = [
    { label: 'All', value: undefined },
    { label: 'Active', value: 'active' },
    { label: 'Paused', value: 'paused' },
    { label: 'Completed', value: 'completed' },
  ];

  if (loading && projects.length === 0) {
    return (
      <View style={styles.center}>
        <ActivityIndicator size="large" color={colors.secondary} />
      </View>
    );
  }

  if (error) {
    return (
      <View style={styles.center}>
        <Text style={[styles.errorText, { color: colors.text }]}>{error}</Text>
        <TouchableOpacity style={[styles.retryButton, { backgroundColor: colors.secondary }]} onPress={refresh}>
          <Text style={styles.retryText}>Retry</Text>
        </TouchableOpacity>
      </View>
    );
  }

  return (
    <View style={styles.subViewContainer}>
      <View style={styles.filterWrapper}>
        <ScrollView horizontal showsHorizontalScrollIndicator={false} contentContainerStyle={styles.filterContent}>
          {statusFilters.map((filter) => (
            <TouchableOpacity
              key={filter.label}
              style={[
                styles.filterChip,
                {
                  backgroundColor: statusFilter === filter.value ? colors.secondary : colors.surface,
                  borderColor: colors.border,
                  borderWidth: 1,
                },
              ]}
              onPress={() => setStatusFilter(filter.value)}
            >
              <Text style={[styles.filterText, { color: statusFilter === filter.value ? '#FFFFFF' : colors.text }]}>
                {filter.label}
              </Text>
            </TouchableOpacity>
          ))}
        </ScrollView>
      </View>

      <ScrollView
        style={styles.scroll}
        contentContainerStyle={styles.scrollContent}
        showsVerticalScrollIndicator={false}
        refreshControl={
          <RefreshControl refreshing={refreshing} onRefresh={handleRefresh} tintColor={colors.secondary} />
        }
      >
        {projects.length === 0 ? (
          <View style={styles.emptySubContainer}>
            <Ionicons name="folder-open-outline" size={48} color={colors.textMuted} style={{ marginBottom: 12 }} />
            <Text style={[styles.emptyText, { color: colors.textMuted }]}>No projects found</Text>
          </View>
        ) : (
          projects.map((project) => (
            <ProjectCard key={project.id} project={project} />
          ))
        )}
      </ScrollView>
    </View>
  );
}

// ============================================
// GOALS TAB VIEW
// ============================================
function GoalsView({ colors }: { colors: any }) {
  const [statusFilter, setStatusFilter] = useState<GoalStatus | undefined>(undefined);
  const [categoryFilter, setCategoryFilter] = useState<GoalCategory | undefined>(undefined);
  const [refreshing, setRefreshing] = useState(false);

  const { goals, loading, error, refresh } = useGoals({
    status: statusFilter,
    category: categoryFilter,
    limit: 100,
  });

  const { routines, completeRoutineById, refresh: refreshRoutines } = useRoutines({
    active: true,
    limit: 100,
  });

  const handleRefresh = async () => {
    setRefreshing(true);
    try {
      await Promise.all([refresh(), refreshRoutines()]);
    } finally {
      setRefreshing(false);
    }
  };

  const routinesByGoal = useMemo(() => {
    const map = new Map<number, typeof routines>();
    routines.forEach((routine) => {
      if (routine.goal_id) {
        if (!map.has(routine.goal_id)) {
          map.set(routine.goal_id, []);
        }
        map.get(routine.goal_id)!.push(routine);
      }
    });
    return map;
  }, [routines]);

  const statusFilters: Array<{ label: string; value: GoalStatus | undefined }> = [
    { label: 'All', value: undefined },
    { label: 'Active', value: 'active' },
    { label: 'Achieved', value: 'achieved' },
  ];

  if (loading && goals.length === 0) {
    return (
      <View style={styles.center}>
        <ActivityIndicator size="large" color={colors.secondary} />
      </View>
    );
  }

  if (error) {
    return (
      <View style={styles.center}>
        <Text style={[styles.errorText, { color: colors.text }]}>{error}</Text>
        <TouchableOpacity style={[styles.retryButton, { backgroundColor: colors.secondary }]} onPress={refresh}>
          <Text style={styles.retryText}>Retry</Text>
        </TouchableOpacity>
      </View>
    );
  }

  return (
    <View style={styles.subViewContainer}>
      <View style={styles.filterWrapper}>
        <ScrollView horizontal showsHorizontalScrollIndicator={false} contentContainerStyle={styles.filterContent}>
          {statusFilters.map((filter) => (
            <TouchableOpacity
              key={filter.label}
              style={[
                styles.filterChip,
                {
                  backgroundColor: statusFilter === filter.value ? colors.secondary : colors.surface,
                  borderColor: colors.border,
                  borderWidth: 1,
                },
              ]}
              onPress={() => setStatusFilter(filter.value)}
            >
              <Text style={[styles.filterText, { color: statusFilter === filter.value ? '#FFFFFF' : colors.text }]}>
                {filter.label}
              </Text>
            </TouchableOpacity>
          ))}
        </ScrollView>
      </View>

      <ScrollView
        style={styles.scroll}
        contentContainerStyle={styles.scrollContent}
        showsVerticalScrollIndicator={false}
        refreshControl={
          <RefreshControl refreshing={refreshing} onRefresh={handleRefresh} tintColor={colors.secondary} />
        }
      >
        {goals.length === 0 ? (
          <View style={styles.emptySubContainer}>
            <Ionicons name="trophy-outline" size={48} color={colors.textMuted} style={{ marginBottom: 12 }} />
            <Text style={[styles.emptyText, { color: colors.textMuted }]}>No goals found</Text>
          </View>
        ) : (
          goals.map((goal) => (
            <GoalCard
              key={goal.id}
              goal={goal}
              linkedRoutines={routinesByGoal.get(goal.id) || []}
              onRoutineComplete={async (rid, notes) => {
                await completeRoutineById(rid, notes);
              }}
            />
          ))
        )}
      </ScrollView>
    </View>
  );
}

// ============================================
// FINANCE TAB VIEW
// ============================================
function FinanceView({ colors }: { colors: any }) {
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

  useEffect(() => {
    if (Platform.OS !== 'android') {
      setSmsPermission('granted');
      return;
    }
    PermissionsAndroid.check(PermissionsAndroid.PERMISSIONS.READ_SMS)
      .then((granted) => {
        setSmsPermission(granted ? 'granted' : 'denied');
      })
      .catch(() => {
        setSmsPermission('denied');
      });
  }, []);

  useEffect(() => {
    setLoading(true);
    load(selectedDays).finally(() => setLoading(false));
  }, [selectedDays, load]);

  const handleRefresh = async () => {
    setRefreshing(true);
    await load(selectedDays);
    setRefreshing(false);
  };

  const requestSmsPermission = async (): Promise<'granted' | 'denied' | 'never_ask_again'> => {
    try {
      const result = await PermissionsAndroid.request(
        PermissionsAndroid.PERMISSIONS.READ_SMS,
        {
          title: 'SMS Access Required',
          message: 'Grant SMS permissions to allow automatic bank parsing and expense tracking.',
          buttonPositive: 'Allow',
          buttonNegative: 'Cancel',
        }
      );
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
      return 'denied';
    }
  };

  const handleSync = async () => {
    setSyncing(true);
    setSyncResult(null);
    try {
      if (Platform.OS === 'android') {
        const permResult = await requestSmsPermission();
        if (permResult === 'never_ask_again') {
          setSyncResult('Settings required');
          Linking.openSettings();
          return;
        }
        if (permResult === 'denied') {
          setSyncResult('Permission denied');
          return;
        }
      }
      await triggerSmsSyncNow();
      await load(selectedDays);
      setSyncResult('Sync complete');
    } catch (e: any) {
      setSyncResult(e.message || 'Sync failed');
    } finally {
      setSyncing(false);
      setTimeout(() => setSyncResult(null), 3000);
    }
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
      Alert.alert('Error', e.message || 'Failed to save transaction');
    } finally {
      setEditSaving(false);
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

  if (loading && !summary) {
    return (
      <View style={styles.center}>
        <ActivityIndicator size="large" color={colors.secondary} />
      </View>
    );
  }

  const formatRs = (amount: number) => `₹${amount.toFixed(0)}`;
  const maxCategorySpend = summary?.by_category[0]?.total ?? 1;

  return (
    <View style={styles.subViewContainer}>
      {/* Finance Action Controls */}
      <View style={styles.financeHeaderRow}>
        <View style={styles.financeHeaderLeft}>
          <TouchableOpacity
            style={[styles.syncBtn, { backgroundColor: colors.secondary }]}
            onPress={handleSync}
            disabled={syncing}
          >
            {syncing ? <ActivityIndicator size="small" color="#fff" /> : <Ionicons name="sync" size={14} color="#FFF" />}
            <Text style={styles.syncBtnText}>{syncing ? 'Syncing...' : 'Sync SMS'}</Text>
          </TouchableOpacity>
          {syncResult && <Text style={[styles.syncResultText, { color: colors.tertiary }]}>{syncResult}</Text>}
        </View>

        {/* Days filters */}
        <View style={styles.daysFilterRow}>
          {PERIODS.map((p) => (
            <TouchableOpacity
              key={p.days}
              style={[
                styles.daysChip,
                { backgroundColor: selectedDays === p.days ? colors.secondary : colors.surface },
              ]}
              onPress={() => setSelectedDays(p.days)}
            >
              <Text style={{ color: selectedDays === p.days ? '#FFF' : colors.text, fontSize: 12, fontWeight: '600' }}>
                {p.label}
              </Text>
            </TouchableOpacity>
          ))}
        </View>
      </View>

      {/* Permission banner structured inside the feed */}
      {Platform.OS === 'android' && smsPermission !== 'granted' && smsPermission !== 'unknown' && (
        <TouchableOpacity
          style={[styles.permBanner, { backgroundColor: 'rgba(245, 158, 11, 0.12)', borderColor: 'rgba(245, 158, 11, 0.25)' }]}
          onPress={smsPermission === 'never_ask_again' ? Linking.openSettings : requestSmsPermission}
        >
          <Ionicons name="warning-outline" size={18} color={colors.warning} />
          <View style={styles.permBannerText}>
            <Text style={{ color: colors.text, fontSize: 13, fontWeight: '600' }}>SMS access needed</Text>
            <Text style={{ color: colors.textMuted, fontSize: 11, marginTop: 2 }}>Tap to authorize automatic transaction parsing.</Text>
          </View>
        </TouchableOpacity>
      )}

      <ScrollView
        style={styles.scroll}
        contentContainerStyle={styles.scrollContent}
        showsVerticalScrollIndicator={false}
        refreshControl={
          <RefreshControl refreshing={refreshing} onRefresh={handleRefresh} tintColor={colors.secondary} />
        }
      >
        {/* Metric panels */}
        <View style={styles.summaryRow}>
          <View style={[styles.summaryCard, { backgroundColor: colors.surfaceGlass, borderColor: colors.border }]}>
            <Text style={[styles.summaryLabel, { color: colors.textMuted }]}>TOTAL OUTFLOW</Text>
            <Text style={[styles.summaryAmount, { color: colors.error }]}>{formatRs(summary?.total_spent ?? 0)}</Text>
          </View>
          <View style={[styles.summaryCard, { backgroundColor: colors.surfaceGlass, borderColor: colors.border }]}>
            <Text style={[styles.summaryLabel, { color: colors.textMuted }]}>INFLOW</Text>
            <Text style={[styles.summaryAmount, { color: colors.success }]}>{formatRs(summary?.total_credited ?? 0)}</Text>
          </View>
        </View>

        {/* Budgets Progress Tracker */}
        {summary && summary.by_category.length > 0 && (
          <View style={[styles.sectionCard, { backgroundColor: colors.surfaceGlass, borderColor: colors.border }]}>
            <Text style={[styles.sectionTitle, { color: colors.text }]}>Category Limits</Text>
            {summary.by_category.map((cat) => {
              const budget = budgets.find((b) => b.category === cat.category);
              const catColor = CATEGORY_COLORS[cat.category] ?? '#A8A8A8';
              const iconName = CATEGORY_ICONS[cat.category] ?? 'ellipsis-horizontal-circle';
              const pct = budget ? Math.min(budget.percent_used / 100, 1) : 0;
              const isOver = budget ? budget.percent_used >= 100 : false;
              return (
                <TouchableOpacity
                  key={cat.category}
                  style={styles.budgetRow}
                  onPress={() => {
                    setBudgetCategory(cat.category);
                    setBudgetInput(budget ? String(budget.monthly_limit) : '');
                  }}
                  activeOpacity={0.7}
                >
                  <View style={[styles.catIcon, { backgroundColor: 'rgba(99, 102, 241, 0.08)' }]}>
                    <Ionicons name={iconName as any} size={15} color={catColor} />
                  </View>
                  <View style={{ flex: 1, marginLeft: 12 }}>
                    <View style={styles.budgetLabelRow}>
                      <Text style={{ color: colors.text, fontWeight: '600', fontSize: 14 }}>{cat.category}</Text>
                      {budget ? (
                        <Text style={{ color: isOver ? colors.error : colors.text, fontSize: 13, fontWeight: '500' }}>
                          {formatRs(budget.spent_this_month)} / {formatRs(budget.monthly_limit)}
                        </Text>
                      ) : (
                        <Text style={{ color: colors.tertiary, fontSize: 12 }}>Set limit</Text>
                      )}
                    </View>
                    {budget && (
                      <View style={[styles.barTrack, { backgroundColor: colors.surface }]}>
                        <View style={[styles.barFill, { width: `${pct * 100}%`, backgroundColor: isOver ? colors.error : colors.tertiary }]} />
                      </View>
                    )}
                  </View>
                </TouchableOpacity>
              );
            })}
          </View>
        )}

        {/* Recent Transactions list */}
        {transactions.length > 0 && (
          <View style={[styles.sectionCard, { backgroundColor: colors.surfaceGlass, borderColor: colors.border }]}>
            <Text style={[styles.sectionTitle, { color: colors.text, marginBottom: 12 }]}>Recent Outflows</Text>
            {transactions.map((tx, idx) => {
              const isDebit = tx.type === 'debit';
              return (
                <TouchableOpacity
                  key={tx.id}
                  style={[styles.txRow, idx !== transactions.length - 1 && { borderBottomWidth: StyleSheet.hairlineWidth, borderBottomColor: colors.border }]}
                  onPress={() => {
                    setEditingTx(tx);
                    setEditCategory(tx.category);
                    setEditMerchant(tx.merchant ?? '');
                    setEditNotes(tx.notes ?? '');
                  }}
                >
                  <View style={styles.txLeft}>
                    <Text style={{ color: colors.text, fontWeight: '600', fontSize: 14 }} numberOfLines={1}>
                      {tx.merchant || tx.bank || 'Unknown'}
                    </Text>
                    <Text style={{ color: colors.textMuted, fontSize: 11, marginTop: 4 }}>
                      {tx.category} · {new Date(tx.transaction_date).toLocaleDateString('en-IN', { day: '2-digit', month: 'short' })}
                    </Text>
                  </View>
                  <Text style={{ color: isDebit ? colors.error : colors.success, fontWeight: '700', fontSize: 14 }}>
                    {isDebit ? '-' : '+'}{formatRs(tx.amount)}
                  </Text>
                </TouchableOpacity>
              );
            })}
          </View>
        )}
      </ScrollView>

      {/* Transaction Editor Modal */}
      <Modal visible={editingTx !== null} animationType="slide" presentationStyle="formSheet">
        <SafeAreaView style={[styles.modalContainer, { backgroundColor: colors.background }]}>
          <View style={[styles.modalHeader, { borderColor: colors.border }]}>
            <Text style={{ color: colors.text, fontSize: 18, fontWeight: '700' }}>Edit Outflow</Text>
            <TouchableOpacity onPress={() => setEditingTx(null)}>
              <Ionicons name="close" size={24} color={colors.textMuted} />
            </TouchableOpacity>
          </View>
          <ScrollView contentContainerStyle={styles.modalBody}>
            <Text style={styles.inputLabel}>Merchant</Text>
            <TextInput
              style={[styles.textInput, { backgroundColor: colors.surface, color: colors.text, borderColor: colors.border }]}
              value={editMerchant}
              onChangeText={setEditMerchant}
            />
            <Text style={styles.inputLabel}>Category</Text>
            <View style={styles.categoryGrid}>
              {ALL_CATEGORIES.map((cat) => (
                <TouchableOpacity
                  key={cat}
                  style={[
                    styles.categoryChip,
                    { backgroundColor: editCategory === cat ? colors.secondary : colors.surface },
                  ]}
                  onPress={() => setEditCategory(cat)}
                >
                  <Text style={{ color: '#fff', fontSize: 12 }}>{cat}</Text>
                </TouchableOpacity>
              ))}
            </View>
            <Text style={styles.inputLabel}>Notes</Text>
            <TextInput
              style={[styles.textInput, { backgroundColor: colors.surface, color: colors.text, borderColor: colors.border }]}
              value={editNotes}
              onChangeText={setEditNotes}
              multiline
            />
            <TouchableOpacity
              style={[styles.modalSaveBtn, { backgroundColor: colors.secondary }]}
              onPress={handleSaveTx}
            >
              {editSaving ? <ActivityIndicator color="#fff" /> : <Text style={styles.modalSaveText}>Save Outflow</Text>}
            </TouchableOpacity>
          </ScrollView>
        </SafeAreaView>
      </Modal>

      {/* Budgets Setter Modal */}
      <Modal visible={budgetCategory !== null} animationType="slide" presentationStyle="formSheet">
        <SafeAreaView style={[styles.modalContainer, { backgroundColor: colors.background }]}>
          <View style={[styles.modalHeader, { borderColor: colors.border }]}>
            <Text style={{ color: colors.text, fontSize: 18, fontWeight: '700' }}>Set limit: {budgetCategory}</Text>
            <TouchableOpacity onPress={() => setBudgetCategory(null)}>
              <Ionicons name="close" size={24} color={colors.textMuted} />
            </TouchableOpacity>
          </View>
          <View style={styles.modalBody}>
            <Text style={styles.inputLabel}>Monthly Limit (₹)</Text>
            <TextInput
              style={[styles.textInput, { backgroundColor: colors.surface, color: colors.text, borderColor: colors.border }]}
              value={budgetInput}
              onChangeText={setBudgetInput}
              keyboardType="numeric"
              placeholder="e.g. 5000"
              placeholderTextColor={colors.textMuted}
            />
            <TouchableOpacity
              style={[styles.modalSaveBtn, { backgroundColor: colors.secondary }]}
              onPress={handleSaveBudget}
            >
              {budgetSaving ? <ActivityIndicator color="#fff" /> : <Text style={styles.modalSaveText}>Save Budget</Text>}
            </TouchableOpacity>
            {budgetCategory && budgets.find((b) => b.category === budgetCategory) && (
              <TouchableOpacity
                style={styles.deleteBtn}
                onPress={() => {
                  handleDeleteBudget(budgetCategory!);
                  setBudgetCategory(null);
                }}
              >
                <Text style={{ color: colors.error, fontSize: 14, fontWeight: '600' }}>Remove Limit</Text>
              </TouchableOpacity>
            )}
          </View>
        </SafeAreaView>
      </Modal>
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
  },
  topAppBar: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    paddingHorizontal: 24,
    paddingVertical: 16,
    borderBottomWidth: 1,
  },
  topAppBarLeft: {
    flexDirection: 'row',
    alignItems: 'center',
  },
  avatarWrapper: {
    width: 36,
    height: 36,
    borderRadius: 18,
    borderWidth: 1,
    alignItems: 'center',
    justifyContent: 'center',
    marginRight: 12,
  },
  topAppBarTitle: {
    fontSize: 18,
    fontWeight: '700',
    letterSpacing: -0.2,
  },
  gearButton: {
    width: 36,
    height: 36,
    borderRadius: 10,
    borderWidth: 1,
    alignItems: 'center',
    justifyContent: 'center',
  },
  contentFeed: {
    flex: 1,
  },
  feedHeader: {
    paddingHorizontal: 24,
    paddingTop: 20,
    marginBottom: 10,
  },
  feedTitle: {
    fontSize: 26,
    fontWeight: '600',
    letterSpacing: -0.5,
    marginBottom: 16,
  },
  subTabsContainer: {
    flexDirection: 'row',
    gap: 8,
  },
  subTabButton: {
    paddingHorizontal: 20,
    paddingVertical: 8,
    borderRadius: 9999,
  },
  subTabButtonText: {
    fontSize: 13,
  },
  subViewContainer: {
    flex: 1,
  },
  center: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
  },
  errorText: {
    fontSize: 14,
    marginBottom: 16,
  },
  retryButton: {
    paddingHorizontal: 20,
    paddingVertical: 10,
    borderRadius: 20,
  },
  retryText: {
    color: '#fff',
    fontSize: 14,
    fontWeight: '600',
  },
  filterWrapper: {
    height: 48,
    marginVertical: 10,
  },
  filterContent: {
    paddingHorizontal: 24,
    gap: 8,
    alignItems: 'center',
  },
  filterChip: {
    paddingHorizontal: 16,
    paddingVertical: 8,
    borderRadius: 16,
  },
  filterText: {
    fontSize: 12,
    fontWeight: '600',
  },
  scroll: {
    flex: 1,
  },
  scrollContent: {
    paddingHorizontal: 24,
    paddingBottom: 110,
  },
  emptySubContainer: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
    paddingVertical: 64,
  },
  emptyText: {
    fontSize: 14,
  },
  financeHeaderRow: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    paddingHorizontal: 24,
    paddingVertical: 12,
  },
  financeHeaderLeft: {
    flexDirection: 'row',
    alignItems: 'center',
  },
  syncBtn: {
    flexDirection: 'row',
    alignItems: 'center',
    paddingHorizontal: 12,
    paddingVertical: 6,
    borderRadius: 8,
  },
  syncBtnText: {
    color: '#FFF',
    fontSize: 12,
    fontWeight: '600',
    marginLeft: 6,
  },
  syncResultText: {
    fontSize: 12,
    marginLeft: 8,
    fontWeight: '600',
  },
  daysFilterRow: {
    flexDirection: 'row',
    gap: 6,
  },
  daysChip: {
    paddingHorizontal: 10,
    paddingVertical: 6,
    borderRadius: 8,
  },
  permBanner: {
    flexDirection: 'row',
    alignItems: 'center',
    padding: 12,
    borderRadius: 12,
    borderWidth: 1,
    marginHorizontal: 24,
    marginBottom: 10,
  },
  permBannerText: {
    marginLeft: 10,
  },
  summaryRow: {
    flexDirection: 'row',
    gap: 12,
    marginBottom: 16,
  },
  summaryCard: {
    flex: 1,
    padding: 16,
    borderRadius: 20,
    borderWidth: 1,
  },
  summaryLabel: {
    fontSize: 9,
    fontWeight: '700',
    letterSpacing: 1.0,
    marginBottom: 4,
  },
  summaryAmount: {
    fontSize: 22,
    fontWeight: '700',
  },
  sectionCard: {
    borderRadius: 24,
    borderWidth: 1,
    padding: 20,
    marginBottom: 16,
  },
  sectionTitle: {
    fontSize: 15,
    fontWeight: '700',
    marginBottom: 12,
  },
  budgetRow: {
    flexDirection: 'row',
    alignItems: 'center',
    marginVertical: 10,
  },
  catIcon: {
    width: 32,
    height: 32,
    borderRadius: 10,
    alignItems: 'center',
    justifyContent: 'center',
  },
  budgetLabelRow: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
  },
  barTrack: {
    height: 4,
    borderRadius: 2,
    marginTop: 8,
    width: '100%',
  },
  barFill: {
    height: '100%',
    borderRadius: 2,
  },
  txRow: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    paddingVertical: 12,
  },
  txLeft: {
    flex: 1,
  },
  modalContainer: {
    flex: 1,
  },
  modalHeader: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    paddingHorizontal: 24,
    paddingVertical: 16,
    borderBottomWidth: 1,
  },
  modalBody: {
    padding: 24,
  },
  inputLabel: {
    fontSize: 13,
    fontWeight: '600',
    marginBottom: 8,
    color: '#94A3B8',
  },
  textInput: {
    height: 48,
    borderRadius: 12,
    borderWidth: 1,
    paddingHorizontal: 16,
    marginBottom: 20,
  },
  categoryGrid: {
    flexDirection: 'row',
    flexWrap: 'wrap',
    gap: 8,
    marginBottom: 20,
  },
  categoryChip: {
    paddingHorizontal: 12,
    paddingVertical: 8,
    borderRadius: 8,
  },
  modalSaveBtn: {
    height: 48,
    borderRadius: 9999, // Pill shape
    alignItems: 'center',
    justifyContent: 'center',
    marginTop: 12,
  },
  modalSaveText: {
    color: '#fff',
    fontSize: 14,
    fontWeight: '600',
  },
  deleteBtn: {
    alignItems: 'center',
    justifyContent: 'center',
    paddingVertical: 12,
    marginTop: 16,
  },
});
