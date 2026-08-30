import React, { useState } from 'react';
import {
  StyleSheet,
  View,
  Text,
  ScrollView,
  TouchableOpacity,
  ActivityIndicator,
  RefreshControl,
  Platform,
} from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { useRouter } from 'expo-router';
import { Ionicons } from '@expo/vector-icons';
import useDashboard from '@/hooks/useDashboard';
import { Colors } from '@/constants/Colors';

export default function HomeScreen() {
  const router = useRouter();
  const { data, loading, error, refresh } = useDashboard();
  const colors = Colors.dark; // Unified Stitch Dark Mode first
  const [refreshing, setRefreshing] = useState(false);

  const handleRefresh = async () => {
    setRefreshing(true);
    try {
      await refresh();
    } finally {
      setRefreshing(false);
    }
  };

  // Get current date formatting
  const getFormattedDate = () => {
    const options: any = { weekday: 'long', month: 'short', day: 'numeric' };
    return new Date().toLocaleDateString('en-US', options).toUpperCase();
  };

  const getCurrentDayName = () => {
    const options: any = { weekday: 'long' };
    return new Date().toLocaleDateString('en-US', options);
  };

  if (loading && !data) {
    return (
      <SafeAreaView style={[styles.container, { backgroundColor: colors.background }]}>
        <View style={styles.center}>
          <ActivityIndicator size="large" color={colors.secondary} />
          <Text style={[styles.loadingText, { color: colors.textMuted }]}>Loading dashboard...</Text>
        </View>
      </SafeAreaView>
    );
  }

  if (error) {
    return (
      <SafeAreaView style={[styles.container, { backgroundColor: colors.background }]}>
        <View style={styles.center}>
          <Ionicons name="alert-circle-outline" size={48} color="#FF6B6B" />
          <Text style={[styles.errorText, { color: colors.text }]}>{error}</Text>
          <TouchableOpacity
            style={[styles.retryButton, { backgroundColor: colors.secondary }]}
            onPress={refresh}
          >
            <Text style={styles.retryText}>Retry</Text>
          </TouchableOpacity>
        </View>
      </SafeAreaView>
    );
  }

  return (
    <SafeAreaView style={[styles.container, { backgroundColor: colors.background }]}>
      {/* Premium Header */}
      <View style={[styles.header, { borderColor: colors.border }]}>
        <View>
          <Text style={[styles.headerTitleText, { color: colors.text }]}>Jess</Text>
        </View>
        <TouchableOpacity
          style={[styles.gearButton, { backgroundColor: colors.surface, borderColor: colors.border }]}
          onPress={() => router.push('/(tabs)/settings')}
          activeOpacity={0.7}
        >
          <Ionicons name="settings-sharp" size={20} color={colors.textMuted} />
        </TouchableOpacity>
      </View>

      <ScrollView
        style={styles.scroll}
        contentContainerStyle={styles.scrollContent}
        showsVerticalScrollIndicator={false}
        refreshControl={
          <RefreshControl
            refreshing={refreshing}
            onRefresh={handleRefresh}
            tintColor={colors.secondary}
            colors={[colors.secondary]}
          />
        }
      >
        {/* Dynamic Day Header */}
        <View style={styles.pageHeader}>
          <Text style={[styles.pageHeading, { color: colors.text }]}>{getCurrentDayName()}</Text>
          <View style={styles.attentionRow}>
            <Ionicons name="eye-outline" size={14} color={colors.textMuted} style={{ marginRight: 6 }} />
            <Text style={[styles.attentionText, { color: colors.textMuted }]}>Jess is paying attention</Text>
          </View>
        </View>

        {/* Active Focus Sprint Card */}
        <TouchableOpacity 
          style={[styles.sprintCard, { backgroundColor: colors.surface, borderColor: colors.border }]}
          onPress={() => router.push('/assistant')}
          activeOpacity={0.8}
        >
          {/* Subtle background gradient overlay for focus state */}
          <View style={styles.sprintHeader}>
            <View style={[styles.sprintBadge, { backgroundColor: 'rgba(139, 124, 246, 0.12)', borderColor: 'rgba(139, 124, 246, 0.25)' }]}>
              <Ionicons name="bolt" size={12} color={colors.secondary} style={{ marginRight: 4 }} />
              <Text style={[styles.sprintBadgeText, { color: colors.secondary }]}>Sprint active — 14 min left</Text>
            </View>
            <TouchableOpacity hitSlop={{ top: 10, bottom: 10, left: 10, right: 10 }}>
              <Ionicons name="ellipsis-horizontal" size={18} color={colors.textMuted} />
            </TouchableOpacity>
          </View>
          <View style={styles.sprintTitleContainer}>
            <Text style={[styles.sprintTitle, { color: colors.text }]}>Backend Review</Text>
            <Text style={[styles.sprintMeta, { color: colors.textMuted }]}>Started 6m ago</Text>
          </View>
          <View style={[styles.sprintProgressTrack, { backgroundColor: colors.surfaceContainer }]}>
            <View style={[styles.sprintProgressFill, { width: '30%', backgroundColor: colors.primary }]} />
          </View>
        </TouchableOpacity>

        {/* Commitments Section */}
        <View style={styles.sectionContainer}>
          <Text style={[styles.sectionHeadingTitle, { color: colors.textMuted }]}>COMMITMENTS</Text>
          <View style={[styles.cardContainer, { backgroundColor: colors.surface, borderColor: colors.border }]}>
            <TouchableOpacity style={[styles.commitmentItem, { borderColor: colors.border }]} activeOpacity={0.7}>
              <View style={[styles.checkboxCircle, { borderColor: colors.border }]} />
              <Text style={[styles.commitmentText, { color: colors.text }]}>Review Q3 architectural docs</Text>
            </TouchableOpacity>
            
            <TouchableOpacity style={[styles.commitmentItem, styles.commitmentItemWithMeta, { borderColor: colors.border, backgroundColor: 'rgba(31, 31, 38, 0.3)' }]} activeOpacity={0.7}>
              <View style={[styles.checkboxCircle, { borderColor: colors.border }]} />
              <View style={{ flex: 1 }}>
                <Text style={[styles.commitmentText, { color: colors.text }]}>Finalize API payload structure with team</Text>
                <View style={[styles.memoryBadge, { backgroundColor: colors.surfaceContainer, borderColor: colors.border }]}>
                  <Ionicons name="hardware-chip-outline" size={11} color={colors.textMuted} style={{ marginRight: 4 }} />
                  <Text style={[styles.memoryBadgeText, { color: colors.textMuted }]}>(you said this 4 days ago)</Text>
                </View>
              </View>
            </TouchableOpacity>
            
            <TouchableOpacity style={styles.commitmentItem} activeOpacity={0.7}>
              <View style={[styles.checkboxCircle, { borderColor: colors.border }]} />
              <Text style={[styles.commitmentText, { color: colors.text }]}>Reply to Sarah's email regarding timeline</Text>
            </TouchableOpacity>
          </View>
        </View>

        {/* Routines Section */}
        <View style={styles.sectionContainer}>
          <Text style={[styles.sectionHeadingTitle, { color: colors.textMuted }]}>ROUTINES</Text>
          <View style={[styles.cardContainer, { backgroundColor: colors.surface, borderColor: colors.border }]}>
            <View style={[styles.routineRow, { borderColor: colors.border }]}>
              <View style={styles.routineLeftContainer}>
                <View style={[styles.routineIconWrapper, { backgroundColor: colors.surfaceContainer }]}>
                  <Ionicons name="water-outline" size={16} color={colors.textMuted} />
                </View>
                <Text style={[styles.routineTextLabel, { color: colors.text }]}>Morning Hydration</Text>
              </View>
              <View style={styles.routineRightContainer}>
                <Ionicons name="checkmark" size={14} color={colors.secondary} style={{ marginRight: 4 }} />
                <Text style={[styles.routineStreakText, { color: colors.secondary }]}>12 day streak</Text>
              </View>
            </View>

            <View style={styles.routineRow}>
              <View style={styles.routineLeftContainer}>
                <View style={[styles.routineIconWrapper, { backgroundColor: colors.surfaceContainer }]}>
                  <Ionicons name="book-outline" size={16} color={colors.textMuted} />
                </View>
                <Text style={[styles.routineTextLabel, { color: colors.text }]}>Read 20 pages</Text>
              </View>
              <View style={styles.routineRightContainer}>
                <Ionicons name="checkmark" size={14} color={colors.secondary} style={{ marginRight: 4 }} />
                <Text style={[styles.routineStreakText, { color: colors.secondary }]}>5 day streak</Text>
              </View>
            </View>
          </View>
        </View>
      </ScrollView>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
  },
  center: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
    padding: 24,
  },
  loadingText: {
    marginTop: 12,
    fontSize: 14,
  },
  errorText: {
    fontSize: 14,
    textAlign: 'center',
    marginBottom: 16,
  },
  retryButton: {
    paddingHorizontal: 20,
    paddingVertical: 10,
    borderRadius: 9999,
  },
  retryText: {
    color: '#fff',
    fontSize: 14,
    fontWeight: '600',
  },
  header: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    paddingHorizontal: 24,
    paddingVertical: 16,
    borderBottomWidth: 1,
  },
  headerTitleText: {
    fontSize: 22,
    fontWeight: '700',
    letterSpacing: -0.5,
  },
  gearButton: {
    width: 40,
    height: 40,
    borderRadius: 12,
    borderWidth: 1,
    alignItems: 'center',
    justifyContent: 'center',
  },
  scroll: {
    flex: 1,
  },
  scrollContent: {
    paddingHorizontal: 24,
    paddingTop: 20,
    paddingBottom: 110, // Generous padding so contents clear the floating tabbar
  },
  pageHeader: {
    marginTop: 16,
    marginBottom: 20,
  },
  pageHeading: {
    fontSize: 26,
    fontWeight: '600',
    letterSpacing: -0.5,
  },
  attentionRow: {
    flexDirection: 'row',
    alignItems: 'center',
    marginTop: 6,
  },
  attentionText: {
    fontSize: 14,
    fontWeight: '400',
  },
  sprintCard: {
    padding: 16,
    borderRadius: 16,
    borderWidth: 1,
    marginBottom: 24,
    overflow: 'hidden',
    position: 'relative',
    ...Platform.select({
      ios: {
        shadowColor: '#22d3ee',
        shadowOffset: { width: 0, height: 4 },
        shadowOpacity: 0.05,
        shadowRadius: 10,
      },
      android: {
        elevation: 1,
      },
    }),
  },
  sprintHeader: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
  },
  sprintBadge: {
    flexDirection: 'row',
    alignItems: 'center',
    paddingHorizontal: 12,
    paddingVertical: 4,
    borderRadius: 9999,
  },
  sprintBadgeText: {
    fontSize: 11,
    fontWeight: '600',
  },
  sprintTitleContainer: {
    marginTop: 16,
    marginBottom: 12,
  },
  sprintTitle: {
    fontSize: 20,
    fontWeight: '600',
    letterSpacing: -0.2,
  },
  sprintMeta: {
    fontSize: 12,
    marginTop: 4,
  },
  sprintProgressTrack: {
    height: 4,
    borderRadius: 2,
    overflow: 'hidden',
    marginTop: 8,
  },
  sprintProgressFill: {
    height: '100%',
    borderRadius: 2,
  },
  sectionContainer: {
    marginBottom: 24,
  },
  sectionHeadingTitle: {
    fontSize: 11,
    fontWeight: '700',
    letterSpacing: 1.2,
    paddingHorizontal: 4,
    marginBottom: 8,
  },
  cardContainer: {
    borderRadius: 16,
    borderWidth: 1,
    overflow: 'hidden',
  },
  commitmentItem: {
    flexDirection: 'row',
    alignItems: 'center',
    padding: 16,
    borderBottomWidth: StyleSheet.hairlineWidth,
  },
  commitmentItemWithMeta: {
    paddingVertical: 12,
  },
  checkboxCircle: {
    width: 20,
    height: 20,
    borderRadius: 10,
    borderWidth: 2,
    marginRight: 12,
  },
  commitmentText: {
    fontSize: 14,
    fontWeight: '500',
    flex: 1,
  },
  memoryBadge: {
    flexDirection: 'row',
    alignItems: 'center',
    borderWidth: 1,
    borderRadius: 9999,
    paddingHorizontal: 10,
    paddingVertical: 4,
    marginTop: 6,
    alignSelf: 'flex-start',
  },
  memoryBadgeText: {
    fontSize: 11,
  },
  routineRow: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    padding: 16,
    borderBottomWidth: StyleSheet.hairlineWidth,
  },
  routineLeftContainer: {
    flexDirection: 'row',
    alignItems: 'center',
  },
  routineIconWrapper: {
    width: 32,
    height: 32,
    borderRadius: 8,
    alignItems: 'center',
    justifyContent: 'center',
    marginRight: 12,
  },
  routineTextLabel: {
    fontSize: 14,
    fontWeight: '500',
  },
  routineRightContainer: {
    flexDirection: 'row',
    alignItems: 'center',
  },
  routineStreakText: {
    fontSize: 12,
    fontWeight: '600',
  },
});
