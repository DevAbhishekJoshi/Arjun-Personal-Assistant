import React, { useState } from 'react';
import { StyleSheet, View, Text, TouchableOpacity, ActivityIndicator } from 'react-native';
import { Colors } from '@/constants/Colors';
import { useColorScheme } from '@/hooks/useColorScheme';
import { Ionicons } from '@expo/vector-icons';
import ProgressRing from '@/components/ProgressRing';
import { Routine } from '@/services/api';

type RoutineTrackerProps = {
  routine: Routine;
  onComplete: (id: number, notes?: string) => Promise<void>;
  weeklyCompletionPercentage?: number;
};

export default function RoutineTracker({
  routine,
  onComplete,
  weeklyCompletionPercentage = 0,
}: RoutineTrackerProps) {
  const colorScheme = useColorScheme();
  const colors = Colors[colorScheme ?? 'light'];
  const [completing, setCompleting] = useState(false);

  const handleComplete = async () => {
    setCompleting(true);
    try {
      await onComplete(routine.id);
    } finally {
      setCompleting(false);
    }
  };

  // Check if routine was completed today
  const isCompletedToday = () => {
    if (!routine.last_completed) return false;
    const lastCompleted = new Date(routine.last_completed);
    const today = new Date();
    return (
      lastCompleted.getDate() === today.getDate() &&
      lastCompleted.getMonth() === today.getMonth() &&
      lastCompleted.getFullYear() === today.getFullYear()
    );
  };

  const completed = isCompletedToday();

  return (
    <View
      style={[
        styles.container,
        {
          backgroundColor: colorScheme === 'dark' ? '#1E1E1E' : '#FFFFFF',
          borderColor: colorScheme === 'dark' ? '#2A2A2A' : '#E0E0E0',
        },
      ]}
    >
      <View style={styles.content}>
        <View style={styles.leftSection}>
          <ProgressRing
            progress={weeklyCompletionPercentage}
            size={50}
            strokeWidth={5}
            showPercentage={false}
            animated={true}
          />
        </View>

        <View style={styles.middleSection}>
          <Text style={[styles.title, { color: colors.text }]} numberOfLines={1}>
            {routine.title}
          </Text>
          {routine.description && (
            <Text
              style={[styles.description, { color: colors.icon }]}
              numberOfLines={1}
            >
              {routine.description}
            </Text>
          )}
          <View style={styles.streakRow}>
            <Ionicons name="flame" size={14} color="#FF6B35" />
            <Text style={[styles.streakText, { color: colors.text }]}>
              {routine.current_streak} day streak
            </Text>
            {routine.longest_streak > routine.current_streak && (
              <Text style={[styles.longestStreak, { color: colors.icon }]}>
                (Best: {routine.longest_streak})
              </Text>
            )}
          </View>
        </View>

        <View style={styles.rightSection}>
          {completed ? (
            <View style={[styles.completedBadge, { backgroundColor: '#4CAF50' + '20' }]}>
              <Ionicons name="checkmark-circle" size={24} color="#4CAF50" />
            </View>
          ) : (
            <TouchableOpacity
              style={[
                styles.completeButton,
                {
                  backgroundColor: colors.tint,
                  opacity: completing ? 0.6 : 1,
                },
              ]}
              onPress={handleComplete}
              disabled={completing}
            >
              {completing ? (
                <ActivityIndicator size="small" color="#FFFFFF" />
              ) : (
                <Ionicons name="checkmark" size={20} color="#FFFFFF" />
              )}
            </TouchableOpacity>
          )}
        </View>
      </View>
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    borderRadius: 12,
    padding: 12,
    marginBottom: 12,
    borderWidth: 1,
    shadowColor: '#000',
    shadowOffset: {
      width: 0,
      height: 1,
    },
    shadowOpacity: 0.05,
    shadowRadius: 2,
    elevation: 1,
  },
  content: {
    flexDirection: 'row',
    alignItems: 'center',
  },
  leftSection: {
    marginRight: 12,
  },
  middleSection: {
    flex: 1,
  },
  title: {
    fontSize: 16,
    fontWeight: '600',
    marginBottom: 4,
  },
  description: {
    fontSize: 13,
    marginBottom: 6,
  },
  streakRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 4,
  },
  streakText: {
    fontSize: 12,
    fontWeight: '500',
    marginLeft: 2,
  },
  longestStreak: {
    fontSize: 11,
    marginLeft: 4,
  },
  rightSection: {
    marginLeft: 8,
  },
  completeButton: {
    width: 40,
    height: 40,
    borderRadius: 20,
    justifyContent: 'center',
    alignItems: 'center',
  },
  completedBadge: {
    width: 40,
    height: 40,
    borderRadius: 20,
    justifyContent: 'center',
    alignItems: 'center',
  },
});



