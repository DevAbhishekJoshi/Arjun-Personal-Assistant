import {
  DarkTheme,
  DefaultTheme,
  ThemeProvider,
} from '@react-navigation/native';
import { Stack, useRouter, useSegments } from 'expo-router';
import { StatusBar } from 'expo-status-bar';
import { useEffect, useRef } from 'react';
import { View, ActivityIndicator, StyleSheet, PermissionsAndroid, AppState, AppStateStatus } from 'react-native';
import 'react-native-reanimated';
import { Platform } from 'react-native';
import { useColorScheme } from '@/hooks/useColorScheme';
import { AuthProvider, useAuth } from '@/contexts/AuthContext';
import { registerSmsSyncTask, triggerSmsSyncNow } from '@/tasks/smsSyncTask';
import * as SecureStore from 'expo-secure-store';
import * as Notifications from 'expo-notifications';
import {
  requestNotificationPermission,
  isDigestDue,
  sendDailyDigest,
  sendInsightNotification,
} from '@/services/notificationsService';
import { getSpendingSummary } from '@/services/financeApi';
import { getPendingInsight, markInsightNotified } from '@/services/insightsApi';

const LAST_SYNC_KEY = 'last_sms_sync';
const AUTO_SYNC_INTERVAL_MS = 60 * 60 * 1000; // 1 hour

// Do required setup for LiveKit React-Native
if (Platform.OS !== 'web') {
  try {
    const { registerGlobals } = require('@livekit/react-native');
    registerGlobals();
  } catch (e) {
    console.warn('LiveKit native modules not available. Voice features will be disabled.', e);
  }
}

async function requestSmsPermissionAndRegisterTask() {
  if (Platform.OS !== 'android') return;
  try {
    const granted = await PermissionsAndroid.request(
      PermissionsAndroid.PERMISSIONS.READ_SMS,
      {
        title: 'SMS Permission',
        message: 'Arjun needs to read bank SMS messages to track your expenses automatically.',
        buttonPositive: 'Allow',
        buttonNegative: 'Deny',
      }
    );
    if (granted === PermissionsAndroid.RESULTS.GRANTED) {
      await registerSmsSyncTask();
    }
  } catch (e) {
    console.warn('[Layout] SMS permission request failed:', e);
  }
}

function RootLayoutNav() {
  const { isAuthenticated, isLoading, requiresBiometric } = useAuth();
  const segments = useSegments();
  const router = useRouter();

  // Handle notification taps — navigate to the insights screen
  useEffect(() => {
    const sub = Notifications.addNotificationResponseReceivedListener((response) => {
      const data = response.notification.request.content.data as Record<string, unknown>;
      if (data?.type === 'jasmine_insight' && data?.insight_id) {
        router.push({
          pathname: '/insights',
          params: {
            insight_id: String(data.insight_id),
            insight_text: String(data.insight_text ?? ''),
            area: String(data.area ?? ''),
          },
        } as any);
      }
    });
    return () => sub.remove();
  }, [router]);

  useEffect(() => {
    if (isLoading) return;

    const inAuthGroup = (segments[0] as string) === '(auth)';
    const onBiometricScreen = segments[1] === 'biometric';

    if (requiresBiometric && !onBiometricScreen) {
      router.replace('/(auth)/biometric' as any);
    } else if (!isAuthenticated && !requiresBiometric && !inAuthGroup) {
      router.replace('/(auth)/login' as any);
    } else if (isAuthenticated && !requiresBiometric && inAuthGroup) {
      router.replace('/(tabs)' as any);
    }
  }, [isAuthenticated, isLoading, requiresBiometric, segments]);

  // Request READ_SMS + notification permissions once authenticated
  useEffect(() => {
    if (isAuthenticated && !requiresBiometric) {
      requestSmsPermissionAndRegisterTask();
      requestNotificationPermission().catch(() => {});
    }
  }, [isAuthenticated, requiresBiometric]);

  // Auto-sync SMS whenever the app comes to the foreground, at most once per hour
  const appState = useRef<AppStateStatus>(AppState.currentState);
  useEffect(() => {
    if (!isAuthenticated || requiresBiometric || Platform.OS !== 'android') return;

    async function maybeSyncOnForeground(nextState: AppStateStatus) {
      if (nextState !== 'active') return;
      try {
        const stored = await SecureStore.getItemAsync(LAST_SYNC_KEY);
        const lastSync = stored ? parseInt(stored, 10) : 0;
        if (Date.now() - lastSync >= AUTO_SYNC_INTERVAL_MS) {
          console.log('[Layout] Auto-syncing SMS on foreground…');
          triggerSmsSyncNow().catch((e) =>
            console.warn('[Layout] Background auto-sync error:', e)
          );
        }
      } catch {
        // Non-fatal — silent
      }

      // Daily digest — fetch summary and notify if 24h have passed
      try {
        if (await isDigestDue()) {
          const summary = await getSpendingSummary(1); // last 24 hours
          if (summary.transaction_count > 0) {
            await sendDailyDigest(summary);
          }
        }
      } catch {
        // Non-fatal — silent
      }

      // Jasmine passive insights — notify if a new one is ready
      try {
        const insight = await getPendingInsight();
        if (insight) {
          await sendInsightNotification(insight);
          await markInsightNotified(insight.id);
        }
      } catch {
        // Non-fatal — silent
      }
    }

    // Run once immediately when the user first authenticates
    maybeSyncOnForeground('active');

    const sub = AppState.addEventListener('change', (nextState) => {
      if (appState.current !== 'active' && nextState === 'active') {
        maybeSyncOnForeground(nextState);
      }
      appState.current = nextState;
    });

    return () => sub.remove();
  }, [isAuthenticated, requiresBiometric]);

  // Show loading screen while checking auth
  if (isLoading) {
    return (
      <View style={styles.loadingContainer}>
        <ActivityIndicator size="large" color="#002CF2" />
      </View>
    );
  }

  return (
    <Stack>
      <Stack.Screen name="(auth)" options={{ headerShown: false }} />
      <Stack.Screen name="(tabs)" options={{ headerShown: false }} />
      <Stack.Screen name="insights" options={{ headerShown: false, presentation: 'modal' }} />
    </Stack>
  );
}

export default function RootLayout() {
  const colorScheme = useColorScheme();

  return (
    <AuthProvider>
      <ThemeProvider value={colorScheme === 'dark' ? DarkTheme : DefaultTheme}>
        <RootLayoutNav />
        <StatusBar style="light" />
      </ThemeProvider>
    </AuthProvider>
  );
}

const styles = StyleSheet.create({
  loadingContainer: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
    backgroundColor: '#000000',
  },
});
