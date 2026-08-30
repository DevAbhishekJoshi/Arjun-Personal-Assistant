import React from 'react';
import { StyleSheet, View, Text, TouchableOpacity, Platform, Dimensions } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { BlurView } from 'expo-blur';
import { Ionicons } from '@expo/vector-icons';
import { Colors } from '@/constants/Colors';
import { useColorScheme } from '@/hooks/useColorScheme';

const { width } = Dimensions.get('window');

export default function TabBar({ state, descriptors, navigation }: any) {
  const colors = Colors.dark; // Always use dark tokens for Future Minimalist

  // Define the tabs we want to show
  const visibleRouteNames = ['index', 'chat', 'life'];

  const getRouteIcon = (routeName: string, focused: boolean) => {
    switch (routeName) {
      case 'index':
        return focused ? 'calendar-clear' : 'calendar-clear-outline';
      case 'chat':
        return focused ? 'chatbubble-ellipses' : 'chatbubble-ellipses-outline';
      case 'life':
        return focused ? 'sparkles' : 'sparkles-outline';
      default:
        return 'ellipse';
    }
  };

  const getRouteLabel = (routeName: string) => {
    switch (routeName) {
      case 'index':
        return 'Today';
      case 'chat':
        return 'Jess';
      case 'life':
        return 'Life';
      default:
        return routeName;
    }
  };

  // Filter routes to only include index, chat, life
  const filteredRoutes = state.routes.filter((route: any) =>
    visibleRouteNames.includes(route.name)
  );

  return (
    <View style={styles.outerContainer}>
      <BlurView
        intensity={Platform.OS === 'ios' ? 25 : 0}
        style={[
          styles.container,
          {
            backgroundColor: Platform.OS === 'ios' ? 'rgba(15, 23, 42, 0.45)' : 'rgba(15, 23, 42, 0.95)',
            borderColor: colors.border,
          },
        ]}
        tint="dark"
      >
        {filteredRoutes.map((route: any, index: number) => {
          const { options } = descriptors[route.key];
          const isFocused = state.index === state.routes.findIndex((r: any) => r.key === route.key);

          const onPress = () => {
            const event = navigation.emit({
              type: 'tabPress',
              target: route.key,
              canPreventDefault: true,
            });

            if (!isFocused && !event.defaultPrevented) {
              navigation.navigate(route.name);
            }
          };

          const onLongPress = () => {
            navigation.emit({
              type: 'tabLongPress',
              target: route.key,
            });
          };

          const label = getRouteLabel(route.name);
          const iconName = getRouteIcon(route.name, isFocused);

          return (
            <TouchableOpacity
              key={route.key}
              accessibilityRole="button"
              accessibilityState={isFocused ? { selected: true } : {}}
              accessibilityLabel={options.tabBarAccessibilityLabel}
              testID={options.tabBarButtonTestID}
              onPress={onPress}
              onLongPress={onLongPress}
              style={styles.tabItem}
              activeOpacity={0.7}
            >
              <View
                style={[
                  styles.iconContainer,
                  isFocused && {
                    backgroundColor: 'rgba(99, 102, 241, 0.12)',
                    borderColor: 'rgba(99, 102, 241, 0.3)',
                    borderWidth: 1,
                  },
                ]}
              >
                <Ionicons
                  name={iconName as any}
                  size={22}
                  color={isFocused ? colors.secondary : colors.textMuted}
                />
              </View>
              <Text
                style={[
                  styles.label,
                  {
                    color: isFocused ? colors.text : colors.textMuted,
                    fontWeight: isFocused ? '600' : '400',
                  },
                ]}
              >
                {label}
              </Text>
              {isFocused && <View style={[styles.activeDot, { backgroundColor: colors.tertiary }]} />}
            </TouchableOpacity>
          );
        })}
      </BlurView>
    </View>
  );
}

const styles = StyleSheet.create({
  outerContainer: {
    position: 'absolute',
    bottom: Platform.OS === 'ios' ? 28 : 20,
    width: width,
    paddingHorizontal: 24,
    backgroundColor: 'transparent',
    alignItems: 'center',
    justifyContent: 'center',
    zIndex: 100,
  },
  container: {
    flexDirection: 'row',
    width: '100%',
    maxWidth: 400,
    borderRadius: 24,
    borderWidth: 1,
    paddingVertical: 10,
    paddingHorizontal: 16,
    justifyContent: 'space-around',
    alignItems: 'center',
    ...Platform.select({
      ios: {
        shadowColor: '#000',
        shadowOffset: { width: 0, height: 10 },
        shadowOpacity: 0.35,
        shadowRadius: 20,
      },
      android: {
        elevation: 8,
      },
    }),
  },
  tabItem: {
    alignItems: 'center',
    justifyContent: 'center',
    flex: 1,
    paddingVertical: 4,
    position: 'relative',
  },
  iconContainer: {
    width: 46,
    height: 32,
    borderRadius: 16,
    alignItems: 'center',
    justifyContent: 'center',
    marginBottom: 4,
  },
  label: {
    fontSize: 11,
    letterSpacing: 0.05,
  },
  activeDot: {
    width: 4,
    height: 4,
    borderRadius: 2,
    marginTop: 4,
    position: 'absolute',
    bottom: -6,
  },
});
