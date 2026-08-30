import React, { useState } from 'react';
import { StyleSheet, View, Text, TouchableOpacity } from 'react-native';
import { Colors } from '@/constants/Colors';
import { useColorScheme } from '@/hooks/useColorScheme';
import { Ionicons } from '@expo/vector-icons';
import { Goal, Milestone } from '@/services/api';
import RoutineTracker from './RoutineTracker';
import { Routine } from '@/services/api';

type GoalCardProps = {
  goal: Goal;
  linkedRoutines?: Routine[];
  onRoutineComplete?: (routineId: number, notes?: string) => Promise<void>;
  onMilestoneToggle?: (goalId: number, milestoneId: number) => void;
};

export default function GoalCard({
  goal,
  linkedRoutines = [],
  onRoutineComplete,
  onMilestoneToggle,
}: GoalCardProps) {
  const colorScheme = useColorScheme();
  const colors = Colors[colorScheme ?? 'light'];
  const [expanded, setExpanded] = useState(false);

  const progress = goal.progress || {
    total: 0,
    completed: 0,
    remaining: 0,
    percentage: 0,
  };

  const formatDate = (dateString?: string) => {
    if (!dateString) return null;
    try {
      const date = new Date(dateString);
      return date.toLocaleDateString('en-US', {
        month: 'short',
        day: 'numeric',
        year: 'numeric',
      });
    } catch {
      return null;
    }
  };

  const getCategoryColor = (category?: string): string => {
    const categoryColors: Record<string, string> = {
      health: '#4CAF50',
      career: '#2196F3',
      financial: '#FF9800',
      personal: '#9C27B0',
      learning: '#00BCD4',
      custom: '#9E9E9E',
    };
    return categoryColors[category || 'custom'] || '#9E9E9E';
  };

  const categoryColor = getCategoryColor(goal.category);

  return (
    <View
      style={[
        styles.card,
        {
          backgroundColor: colorScheme === 'dark' ? '#1E1E1E' : '#FFFFFF',
          borderColor: colorScheme === 'dark' ? '#2A2A2A' : '#E0E0E0',
        },
      ]}
    >
      {/* Header */}
      <TouchableOpacity
        style={styles.header}
        onPress={() => setExpanded(!expanded)}
        activeOpacity={0.7}
      >
        <View style={styles.headerContent}>
          <View style={styles.titleRow}>
            <View
              style={[
                styles.categoryIndicator,
                { backgroundColor: categoryColor },
              ]}
            />
            <Text style={[styles.title, { color: colors.text }]} numberOfLines={1}>
              {goal.title}
            </Text>
          </View>
          <Ionicons
            name={expanded ? 'chevron-up' : 'chevron-down'}
            size={20}
            color={colors.icon}
          />
        </View>

        {goal.description && (
          <Text
            style={[styles.description, { color: colors.icon }]}
            numberOfLines={expanded ? undefined : 1}
          >
            {goal.description}
          </Text>
        )}

        <View style={styles.metaRow}>
          <View style={styles.progressContainer}>
            <View style={styles.progressBar}>
              <View
                style={[
                  styles.progressFill,
                  {
                    width: `${progress.percentage}%`,
                    backgroundColor: categoryColor,
                  },
                ]}
              />
            </View>
            <Text style={[styles.progressText, { color: colors.text }]}>
              {progress.completed}/{progress.total} milestones
            </Text>
          </View>
        </View>
      </TouchableOpacity>

      {/* Expanded Content */}
      {expanded && (
        <View style={styles.expandedContent}>
          {/* Milestones */}
          {goal.milestones && goal.milestones.length > 0 && (
            <View style={styles.section}>
              <Text style={[styles.sectionTitle, { color: colors.text }]}>
                Milestones
              </Text>
              {goal.milestones.map((milestone) => (
                <TouchableOpacity
                  key={milestone.id}
                  style={styles.milestoneItem}
                  onPress={() =>
                    onMilestoneToggle?.(goal.id, milestone.id)
                  }
                  disabled={!onMilestoneToggle}
                >
                  <View
                    style={[
                      styles.milestoneCheckbox,
                      {
                        backgroundColor: milestone.completed
                          ? categoryColor
                          : 'transparent',
                        borderColor: categoryColor,
                      },
                    ]}
                  >
                    {milestone.completed && (
                      <Ionicons name="checkmark" size={14} color="#FFFFFF" />
                    )}
                  </View>
                  <Text
                    style={[
                      styles.milestoneText,
                      { color: colors.text },
                      milestone.completed && styles.milestoneTextCompleted,
                    ]}
                  >
                    {milestone.title}
                  </Text>
                </TouchableOpacity>
              ))}
            </View>
          )}

          {/* Linked Routines */}
          {linkedRoutines.length > 0 && (
            <View style={styles.section}>
              <Text style={[styles.sectionTitle, { color: colors.text }]}>
                Linked Routines
              </Text>
              {linkedRoutines.map((routine) => {
                // Calculate weekly completion percentage
                // For now, using a simple calculation based on streak
                const weeklyPercentage = Math.min(
                  (routine.current_streak / 7) * 100,
                  100
                );

                return (
                  <RoutineTracker
                    key={routine.id}
                    routine={routine}
                    onComplete={async (id, notes) => {
                      await onRoutineComplete?.(id, notes);
                    }}
                    weeklyCompletionPercentage={weeklyPercentage}
                  />
                );
              })}
            </View>
          )}

          {/* Goal Info */}
          <View style={styles.infoRow}>
            {goal.target_date && (
              <View style={styles.infoItem}>
                <Ionicons name="calendar" size={14} color={colors.icon} />
                <Text style={[styles.infoText, { color: colors.icon }]}>
                  Target: {formatDate(goal.target_date)}
                </Text>
              </View>
            )}
            {goal.category && (
              <View style={styles.infoItem}>
                <Ionicons name="pricetag" size={14} color={categoryColor} />
                <Text
                  style={[styles.infoText, { color: categoryColor }]}
                >
                  {goal.category}
                </Text>
              </View>
            )}
          </View>
        </View>
      )}
    </View>
  );
}

const styles = StyleSheet.create({
  card: {
    borderRadius: 12,
    padding: 16,
    marginBottom: 12,
    borderWidth: 1,
    shadowColor: '#000',
    shadowOffset: {
      width: 0,
      height: 2,
    },
    shadowOpacity: 0.1,
    shadowRadius: 3,
    elevation: 2,
  },
  header: {
    width: '100%',
  },
  headerContent: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    marginBottom: 8,
  },
  titleRow: {
    flexDirection: 'row',
    alignItems: 'center',
    flex: 1,
  },
  categoryIndicator: {
    width: 4,
    height: 20,
    borderRadius: 2,
    marginRight: 12,
  },
  title: {
    fontSize: 18,
    fontWeight: '600',
    flex: 1,
  },
  description: {
    fontSize: 14,
    lineHeight: 20,
    marginBottom: 12,
  },
  metaRow: {
    marginTop: 8,
  },
  progressContainer: {
    gap: 6,
  },
  progressBar: {
    height: 6,
    borderRadius: 3,
    backgroundColor: '#E0E0E0',
    overflow: 'hidden',
  },
  progressFill: {
    height: '100%',
    borderRadius: 3,
  },
  progressText: {
    fontSize: 12,
    fontWeight: '500',
  },
  expandedContent: {
    marginTop: 16,
    paddingTop: 16,
    borderTopWidth: 1,
    borderTopColor: '#E0E0E0',
  },
  section: {
    marginBottom: 16,
  },
  sectionTitle: {
    fontSize: 14,
    fontWeight: '600',
    marginBottom: 12,
    textTransform: 'uppercase',
    letterSpacing: 0.5,
  },
  milestoneItem: {
    flexDirection: 'row',
    alignItems: 'center',
    marginBottom: 10,
    gap: 12,
  },
  milestoneCheckbox: {
    width: 24,
    height: 24,
    borderRadius: 6,
    borderWidth: 2,
    justifyContent: 'center',
    alignItems: 'center',
  },
  milestoneText: {
    fontSize: 15,
    flex: 1,
  },
  milestoneTextCompleted: {
    textDecorationLine: 'line-through',
    opacity: 0.6,
  },
  infoRow: {
    flexDirection: 'row',
    flexWrap: 'wrap',
    gap: 16,
    marginTop: 8,
  },
  infoItem: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 6,
  },
  infoText: {
    fontSize: 12,
  },
});



