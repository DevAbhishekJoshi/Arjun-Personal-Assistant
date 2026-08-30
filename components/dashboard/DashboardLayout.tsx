import React, { useState } from 'react';
import { StyleSheet, View, ScrollView, Text, ActivityIndicator, RefreshControl } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Colors } from '@/constants/Colors';
import { useColorScheme } from '@/hooks/useColorScheme';
import SummaryCard from './SummaryCard';
import { DashboardOverview } from '@/services/api';

type DashboardLayoutProps = {
  data: DashboardOverview | null;
  loading: boolean;
  error: string | null;
  onRefresh?: () => void;
  onTaskPress?: () => void;
  onGoalPress?: () => void;
  onRoutinePress?: () => void;
  onProjectPress?: () => void;
};

export default function DashboardLayout({
  data,
  loading,
  error,
  onRefresh,
  onTaskPress,
  onGoalPress,
  onRoutinePress,
  onProjectPress,
}: DashboardLayoutProps) {
  const colorScheme = useColorScheme();
  const colors = Colors[colorScheme ?? 'light'];
  const [refreshing, setRefreshing] = useState(false);

  const handleRefresh = async () => {
    if (!onRefresh) return;
    setRefreshing(true);
    try {
      await onRefresh();
    } finally {
      setRefreshing(false);
    }
  };

  if (loading) {
    return (
      <SafeAreaView
        style={[styles.container, { backgroundColor: colors.background }]}
      >
        <View style={styles.centerContent}>
          <ActivityIndicator size="large" color={colors.tint} />
          <Text style={[styles.loadingText, { color: colors.text }]}>
            Loading dashboard...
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
        </View>
      </SafeAreaView>
    );
  }

  if (!data) {
    return (
      <SafeAreaView
        style={[styles.container, { backgroundColor: colors.background }]}
      >
        <View style={styles.centerContent}>
          <Text style={[styles.emptyText, { color: colors.icon }]}>
            No data available
          </Text>
        </View>
      </SafeAreaView>
    );
  }

  return (
    <SafeAreaView
      style={[styles.container, { backgroundColor: colors.background }]}
    >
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
        {/* Tasks Summary */}
        <View style={styles.row}>
          <View style={styles.halfCard}>
            <SummaryCard
              title="Tasks"
              icon="checkmark-circle"
              onPress={onTaskPress}
            >
              <Text style={[styles.number, { color: colors.text }]}>
                {data.tasks.pending_count} pending
              </Text>
              <Text style={[styles.subtext, { color: colors.icon }]}>
                {data.tasks.completed_count} completed
              </Text>
            </SummaryCard>
          </View>

          <View style={styles.halfCard}>
            <SummaryCard
              title="Goals"
              icon="trophy"
              onPress={onGoalPress}
            >
              <Text style={[styles.number, { color: colors.text }]}>
                {data.goals.active_count} active
              </Text>
              <Text style={[styles.subtext, { color: colors.icon }]}>
                {data.goals.achieved_count} achieved
              </Text>
            </SummaryCard>
          </View>
        </View>

        {/* Today's Routines */}
        <SummaryCard title="Today's Routines" icon="repeat">
          {data.routines.active_routines.length === 0 ? (
            <Text style={[styles.emptyText, { color: colors.icon }]}>
              No active routines
            </Text>
          ) : (
            <View style={styles.routineList}>
              {data.routines.active_routines.map((routine) => (
                <View key={routine.id} style={styles.routineItem}>
                  <Text style={[styles.routineTitle, { color: colors.text }]}>
                    {routine.title}
                  </Text>
                  <Text style={[styles.routineStreak, { color: colors.tint }]}>
                    🔥 {routine.streak} day streak
                  </Text>
                </View>
              ))}
            </View>
          )}
        </SummaryCard>

        {/* Active Projects */}
        <SummaryCard title="Active Projects" icon="folder" onPress={onProjectPress}>
          {data.projects.active_projects.length === 0 ? (
            <Text style={[styles.emptyText, { color: colors.icon }]}>
              No active projects
            </Text>
          ) : (
            <View style={styles.projectList}>
              {data.projects.active_projects.map((project) => (
                <View key={project.id} style={styles.projectItem}>
                  <Text style={[styles.projectName, { color: colors.text }]}>
                    • {project.name}
                  </Text>
                </View>
              ))}
            </View>
          )}
        </SummaryCard>
      </ScrollView>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
  },
  scrollView: {
    flex: 1,
  },
  scrollContent: {
    padding: 16,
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
  },
  emptyText: {
    fontSize: 14,
    fontStyle: 'italic',
  },
  row: {
    flexDirection: 'row',
    gap: 12,
    marginBottom: 0,
  },
  halfCard: {
    flex: 1,
  },
  number: {
    fontSize: 24,
    fontWeight: '700',
    marginBottom: 4,
  },
  subtext: {
    fontSize: 14,
  },
  routineList: {
    gap: 12,
  },
  routineItem: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
  },
  routineTitle: {
    fontSize: 15,
    fontWeight: '500',
    flex: 1,
  },
  routineStreak: {
    fontSize: 13,
    fontWeight: '600',
  },
  projectList: {
    gap: 8,
  },
  projectItem: {
    paddingVertical: 4,
  },
  projectName: {
    fontSize: 15,
  },
});

