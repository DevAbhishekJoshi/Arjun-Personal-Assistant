import { StyleSheet, View, Text } from 'react-native';
import { Colors } from '@/constants/Colors';
import { useColorScheme } from '@/hooks/useColorScheme';

type GreetingWidgetProps = {
  name?: string;
  message?: string;
};

export default function GreetingWidget({ name, message }: GreetingWidgetProps) {
  const colorScheme = useColorScheme();
  const colors = Colors[colorScheme ?? 'light'];

  const greeting = message || `Hello${name ? `, ${name}` : ''}!`;

  return (
    <View style={[styles.container, { backgroundColor: colors.background }]}>
      <Text style={[styles.greeting, { color: colors.text }]}>{greeting}</Text>
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    padding: 20,
    borderRadius: 12,
    marginBottom: 16,
  },
  greeting: {
    fontSize: 24,
    fontWeight: '600',
  },
});




