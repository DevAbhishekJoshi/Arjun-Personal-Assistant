import React, { useState, useMemo } from 'react';
import {
  StyleSheet,
  View,
  Text,
  ScrollView,
  ActivityIndicator,
  TouchableOpacity,
  RefreshControl,
} from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Colors } from '@/constants/Colors';
import { useColorScheme } from '@/hooks/useColorScheme';
import { Ionicons } from '@expo/vector-icons';
import useGoals from '@/hooks/useGoals';
import useRoutines from '@/hooks/useRoutines';
import GoalCard from '@/components/goals/GoalCard';
import { GoalStatus, GoalCategory } from '@/services/api';

export default function GoalsScreen() {
  const colorScheme = useColorScheme();
  const colors = Colors[colorScheme ?? 'light'];
  const [statusFilter, setStatusFilter] = useState<GoalStatus | undefined>(
    undefined
  );
  const [categoryFilter, setCategoryFilter] = useState<
    GoalCategory | undefined
  >(undefined);

  const { goals, loading, error, refresh } = useGoals({
    status: statusFilter,
    category: categoryFilter,
    limit: 100,
  });

  const { routines, completeRoutineById, refresh: refreshRoutines } = useRoutines({
    active: true,
    limit: 100,
  });

  const [refreshing, setRefreshing] = useState(false);

  const handleRefresh = async () => {
    setRefreshing(true);
    try {
      await Promise.all([refresh(), refreshRoutines()]);
    } finally {
      setRefreshing(false);
    }
  };

  // Map routines to goals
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

  const statusFilters: Array<{
    label: string;
    value: GoalStatus | undefined;
  }> = [
    { label: 'All', value: undefined },
    { label: 'Active', value: 'active' },
    { label: 'Achieved', value: 'achieved' },
    { label: 'Abandoned', value: 'abandoned' },
  ];

  const categoryFilters: Array<{
    label: string;
    value: GoalCategory | undefined;
  }> = [
    { label: 'All', value: undefined },
    { label: 'Health', value: 'health' },
    { label: 'Career', value: 'career' },
    { label: 'Financial', value: 'financial' },
    { label: 'Personal', value: 'personal' },
    { label: 'Learning', value: 'learning' },
    { label: 'Custom', value: 'custom' },
  ];

  const handleRoutineComplete = async (routineId: number, notes?: string) => {
    await completeRoutineById(routineId, notes);
  };

  if (loading && goals.length === 0) {
    return (
      <SafeAreaView
        style={[styles.container, { backgroundColor: colors.background }]}
      >
        <View style={styles.centerContent}>
          <ActivityIndicator size="large" color={colors.tint} />
          <Text style={[styles.loadingText, { color: colors.text }]}>
            Loading goals...
          </Text>
        </View>
      </SafeAreaView>
    );
  }

  if (error) {
    return (
      <SafeAreaView
        style={[styles.container, { backgroundColor: colors.background }]}
      >
        <View style={styles.centerContent}>
          <Text style={[styles.errorText, { color: colors.text }]}>
            {error}
          </Text>
          <TouchableOpacity
            style={[styles.retryButton, { backgroundColor: colors.tint }]}
            onPress={refresh}
          >
            <Text style={styles.retryButtonText}>Retry</Text>
          </TouchableOpacity>
        </View>
      </SafeAreaView>
    );
  }

  return (
    <SafeAreaView
      style={[styles.container, { backgroundColor: colors.background }]}
    >
      <View style={styles.header}>
        <Text style={[styles.title, { color: colors.text }]}>Goals</Text>
        <Text style={[styles.subtitle, { color: colors.icon }]}>
          {goals.length} {goals.length === 1 ? 'goal' : 'goals'}
        </Text>
      </View>

      <ScrollView
        horizontal
        showsHorizontalScrollIndicator={false}
        style={styles.filterContainer}
        contentContainerStyle={styles.filterContent}
      >
        {statusFilters.map((filter) => (
          <TouchableOpacity
            key={filter.label}
            style={[
              styles.filterChip,
              {
                backgroundColor:
                  statusFilter === filter.value
                    ? colors.tint
                    : colorScheme === 'dark'
                    ? '#2A2A2A'
                    : '#F0F0F0',
              },
            ]}
            onPress={() => setStatusFilter(filter.value)}
          >
            <Text
              style={[
                styles.filterText,
                {
                  color:
                    statusFilter === filter.value
                      ? '#FFFFFF'
                      : colors.text,
                },
              ]}
            >
              {filter.label}
            </Text>
          </TouchableOpacity>
        ))}
      </ScrollView>

      <ScrollView
        horizontal
        showsHorizontalScrollIndicator={false}
        style={styles.filterContainer}
        contentContainerStyle={styles.filterContent}
      >
        {categoryFilters.map((filter) => (
          <TouchableOpacity
            key={filter.label}
            style={[
              styles.filterChip,
              {
                backgroundColor:
                  categoryFilter === filter.value
                    ? colors.tint
                    : colorScheme === 'dark'
                    ? '#2A2A2A'
                    : '#F0F0F0',
              },
            ]}
            onPress={() => setCategoryFilter(filter.value)}
          >
            <Text
              style={[
                styles.filterText,
                {
                  color:
                    categoryFilter === filter.value
                      ? '#FFFFFF'
                      : colors.text,
                },
              ]}
            >
              {filter.label}
            </Text>
          </TouchableOpacity>
        ))}
      </ScrollView>

      <ScrollView
        style={styles.scrollView}
        contentContainerStyle={styles.scrollContent}
        showsVerticalScrollIndicator={false}
        refreshControl={
          <RefreshControl
            refreshing={refreshing}
            onRefresh={handleRefresh}
            tintColor={colors.tint}
            colors={[colors.tint]}
          />
        }
      >
        {goals.length === 0 ? (
          <View style={styles.emptyContainer}>
            <Ionicons
              name="trophy-outline"
              size={64}
              color={colors.icon}
              style={styles.emptyIcon}
            />
            <Text style={[styles.emptyText, { color: colors.icon }]}>
              No goals found
            </Text>
            {(statusFilter || categoryFilter) && (
              <Text style={[styles.emptySubtext, { color: colors.icon }]}>
                Try changing the filters
              </Text>
            )}
          </View>
        ) : (
          goals.map((goal) => (
            <GoalCard
              key={goal.id}
              goal={goal}
              linkedRoutines={routinesByGoal.get(goal.id) || []}
              onRoutineComplete={handleRoutineComplete}
            />
          ))
        )}
      </ScrollView>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
  },
  centerContent: {
    flex: 1,
    justifyContent: 'center',
    alignItems: 'center',
    padding: 20,
  },
  loadingText: {
    marginTop: 12,
    fontSize: 16,
  },
  errorText: {
    fontSize: 16,
    textAlign: 'center',
    marginBottom: 16,
  },
  retryButton: {
    paddingHorizontal: 20,
    paddingVertical: 10,
    borderRadius: 8,
  },
  retryButtonText: {
    color: '#FFFFFF',
    fontSize: 16,
    fontWeight: '600',
  },
  header: {
    padding: 16,
    paddingBottom: 8,
  },
  title: {
    fontSize: 28,
    fontWeight: '700',
    marginBottom: 4,
  },
  subtitle: {
    fontSize: 14,
  },
  filterContainer: {
    maxHeight: 50,
    marginBottom: 8,
  },
  filterContent: {
    paddingHorizontal: 16,
    gap: 8,
  },
  filterChip: {
    paddingHorizontal: 16,
    paddingVertical: 8,
    borderRadius: 20,
  },
  filterText: {
    fontSize: 14,
    fontWeight: '500',
  },
  scrollView: {
    flex: 1,
  },
  scrollContent: {
    padding: 16,
    paddingTop: 8,
  },
  emptyContainer: {
    flex: 1,
    justifyContent: 'center',
    alignItems: 'center',
    paddingVertical: 60,
  },
  emptyIcon: {
    marginBottom: 16,
    opacity: 0.5,
  },
  emptyText: {
    fontSize: 18,
    fontWeight: '500',
    marginBottom: 8,
  },
  emptySubtext: {
    fontSize: 14,
  },
});

