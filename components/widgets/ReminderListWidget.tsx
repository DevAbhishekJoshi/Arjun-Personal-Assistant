import { StyleSheet, View, Text } from 'react-native';
import { Colors } from '@/constants/Colors';
import { useColorScheme } from '@/hooks/useColorScheme';
import { Ionicons } from '@expo/vector-icons';

type ReminderItem = {
  id: string;
  text: string;
  time?: string;
};

type ReminderListWidgetProps = {
  title?: string;
  items?: ReminderItem[];
};

export default function ReminderListWidget({ title = "Reminders", items = [] }: ReminderListWidgetProps) {
  const colorScheme = useColorScheme();
  const colors = Colors[colorScheme ?? 'light'];

  return (
    <View style={[styles.container, { backgroundColor: colors.background }]}>
      <Text style={[styles.title, { color: colors.text }]}>{title}</Text>
      {items.length === 0 ? (
        <Text style={[styles.emptyText, { color: colors.icon }]}>No reminders</Text>
      ) : (
        <View style={styles.list}>
          {items.map((item) => (
            <View key={item.id} style={styles.reminderItem}>
              <Ionicons name="time-outline" size={20} color={colors.tint} />
              <View style={styles.reminderContent}>
                <Text style={[styles.reminderText, { color: colors.text }]}>{item.text}</Text>
                {item.time && (
                  <Text style={[styles.reminderTime, { color: colors.icon }]}>{item.time}</Text>
                )}
              </View>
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
  reminderItem: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 12,
  },
  reminderContent: {
    flex: 1,
  },
  reminderText: {
    fontSize: 16,
    marginBottom: 2,
  },
  reminderTime: {
    fontSize: 14,
  },
  emptyText: {
    fontSize: 14,
    fontStyle: 'italic',
  },
});




