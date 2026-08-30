import React from 'react';
import { StyleSheet, View, Text, TouchableOpacity } from 'react-native';
import { Colors } from '@/constants/Colors';
import { useColorScheme } from '@/hooks/useColorScheme';
import { Ionicons } from '@expo/vector-icons';
import { Project, Priority } from '@/services/api';

type ProjectCardProps = {
  project: Project;
  onPress?: () => void;
};

const getPriorityColor = (priority?: Priority): string => {
  switch (priority) {
    case 'high':
      return '#F44336';
    case 'medium':
      return '#FFC107';
    case 'low':
      return '#4CAF50';
    default:
      return '#9E9E9E';
  }
};

const getStatusColor = (status: string): string => {
  switch (status) {
    case 'active':
      return '#4CAF50';
    case 'paused':
      return '#FF9800';
    case 'completed':
      return '#2196F3';
    case 'archived':
      return '#9E9E9E';
    default:
      return '#9E9E9E';
  }
};

export default function ProjectCard({ project, onPress }: ProjectCardProps) {
  const colorScheme = useColorScheme();
  const colors = Colors[colorScheme ?? 'light'];

  const priorityColor = getPriorityColor(project.priority);
  const statusColor = getStatusColor(project.status);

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

  const content = (
    <View
      style={[
        styles.card,
        {
          backgroundColor: colorScheme === 'dark' ? '#1E1E1E' : '#FFFFFF',
          borderColor: colorScheme === 'dark' ? '#2A2A2A' : '#E0E0E0',
        },
      ]}
    >
      <View style={styles.header}>
        <View style={styles.titleRow}>
          <Text style={[styles.title, { color: colors.text }]} numberOfLines={1}>
            {project.name}
          </Text>
          {project.priority && (
            <View
              style={[
                styles.priorityBadge,
                { backgroundColor: priorityColor + '20' },
              ]}
            >
              <Text
                style={[styles.priorityText, { color: priorityColor }]}
              >
                {project.priority}
              </Text>
            </View>
          )}
        </View>
        <View style={styles.statusRow}>
          <View
            style={[
              styles.statusDot,
              { backgroundColor: statusColor },
            ]}
          />
          <Text style={[styles.statusText, { color: colors.icon }]}>
            {project.status}
          </Text>
        </View>
      </View>

      {project.description && (
        <Text
          style={[styles.description, { color: colors.icon }]}
          numberOfLines={2}
        >
          {project.description}
        </Text>
      )}

      <View style={styles.footer}>
        {project.category && (
          <View style={styles.category}>
            <Ionicons name="pricetag" size={14} color={colors.icon} />
            <Text style={[styles.categoryText, { color: colors.icon }]}>
              {project.category}
            </Text>
          </View>
        )}
        {project.due_date && (
          <View style={styles.dueDate}>
            <Ionicons name="calendar" size={14} color={colors.icon} />
            <Text style={[styles.dueDateText, { color: colors.icon }]}>
              {formatDate(project.due_date)}
            </Text>
          </View>
        )}
      </View>
    </View>
  );

  if (onPress) {
    return (
      <TouchableOpacity activeOpacity={0.7} onPress={onPress}>
        {content}
      </TouchableOpacity>
    );
  }

  return content;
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
    marginBottom: 8,
  },
  titleRow: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    marginBottom: 6,
  },
  title: {
    fontSize: 18,
    fontWeight: '600',
    flex: 1,
    marginRight: 8,
  },
  priorityBadge: {
    paddingHorizontal: 8,
    paddingVertical: 4,
    borderRadius: 6,
  },
  priorityText: {
    fontSize: 11,
    fontWeight: '600',
    textTransform: 'uppercase',
  },
  statusRow: {
    flexDirection: 'row',
    alignItems: 'center',
  },
  statusDot: {
    width: 8,
    height: 8,
    borderRadius: 4,
    marginRight: 6,
  },
  statusText: {
    fontSize: 13,
    textTransform: 'capitalize',
  },
  description: {
    fontSize: 14,
    lineHeight: 20,
    marginBottom: 12,
  },
  footer: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 16,
  },
  category: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 4,
  },
  categoryText: {
    fontSize: 12,
  },
  dueDate: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 4,
  },
  dueDateText: {
    fontSize: 12,
  },
});



