import { StyleSheet, View, Text, TouchableOpacity } from 'react-native';
import { Colors } from '@/constants/Colors';
import { useColorScheme } from '@/hooks/useColorScheme';
import { Ionicons } from '@expo/vector-icons';

type TaskItem = {
  id: string;
  text: string;
  done: boolean;
};

type TaskListWidgetProps = {
  title?: string;
  items?: TaskItem[];
};

export default function TaskListWidget({ title = "Tasks", items = [] }: TaskListWidgetProps) {
  const colorScheme = useColorScheme();
  const colors = Colors[colorScheme ?? 'light'];

  return (
    <View style={[styles.container, { backgroundColor: colors.background }]}>
      <Text style={[styles.title, { color: colors.text }]}>{title}</Text>
      {items.length === 0 ? (
        <Text style={[styles.emptyText, { color: colors.icon }]}>No tasks</Text>
      ) : (
        <View style={styles.list}>
          {items.map((item) => (
            <View key={item.id} style={styles.taskItem}>
              <View style={[
                styles.checkbox,
                item.done && { backgroundColor: colors.tint },
                { borderColor: colors.icon }
              ]}>
                {item.done && (
                  <Ionicons name="checkmark" size={16} color={colors.background} />
                )}
              </View>
              <Text
                style={[
                  styles.taskText,
                  { color: colors.text },
                  item.done && styles.taskTextDone
                ]}
              >
                {item.text}
              </Text>
            </View>
          ))}
        </View>
      )}
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    padding: 16,
    borderRadius: 12,
    marginBottom: 16,
  },
  title: {
    fontSize: 18,
    fontWeight: '600',
    marginBottom: 12,
  },
  list: {
    gap: 12,
  },
  taskItem: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 12,
  },
  checkbox: {
    width: 24,
    height: 24,
    borderRadius: 6,
    borderWidth: 2,
    alignItems: 'center',
    justifyContent: 'center',
  },
  taskText: {
    fontSize: 16,
    flex: 1,
  },
  taskTextDone: {
    textDecorationLine: 'line-through',
    opacity: 0.6,
  },
  emptyText: {
    fontSize: 14,
    fontStyle: 'italic',
  },
});




