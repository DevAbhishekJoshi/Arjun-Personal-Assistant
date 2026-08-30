import React, { useCallback, useMemo, useState } from 'react';
import {
  StyleSheet,
  View,
  Text,
  ActivityIndicator,
  TouchableOpacity,
  Platform,
} from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { useRouter } from 'expo-router';
import { Ionicons } from '@expo/vector-icons';
import ChatBar from '../assistant/ui/ChatBar';
import ChatLog from '../assistant/ui/ChatLog';
import ConversationsDrawer from '@/components/ConversationsDrawer';
import useTextChat, { Message } from '@/hooks/useTextChat';
import useConversations from '@/hooks/useConversations';
import { Transcription } from '@/hooks/useDataStreamTranscriptions';
import { Colors } from '@/constants/Colors';

const LOCAL_USER_IDENTITY = 'user';

export default function ChatScreen() {
  const router = useRouter();
  const [chatMessage, setChatMessage] = useState('');
  const [isDrawerVisible, setDrawerVisible] = useState(false);
  const colors = Colors.dark; // Unified Stitch Dark Theme

  const {
    messages,
    isLoading,
    isLoadingHistory,
    sendMessage,
    error,
    conversationId,
    startNewConversation,
    loadConversation,
  } = useTextChat();

  const {
    conversations,
    isLoading: isLoadingConversations,
    refresh: refreshConversations,
  } = useConversations();

  // Convert messages to transcriptions format for ChatLog
  const transcriptions: Transcription[] = useMemo(() => {
    return messages.map((msg: Message) => ({
      identity: msg.role === 'user' ? LOCAL_USER_IDENTITY : 'assistant',
      segment: {
        id: msg.id,
        text: msg.content,
        language: '',
        startTime: msg.timestamp,
        endTime: msg.timestamp,
        final: true,
        firstReceivedTime: msg.timestamp,
        lastReceivedTime: msg.timestamp,
      },
    })).reverse(); // Reverse for inverted FlatList
  }, [messages]);

  // Handle sending a message
  const onChatSend = useCallback(async (message: string) => {
    if (!message.trim()) return;
    setChatMessage('');
    await sendMessage(message);
    refreshConversations();
  }, [sendMessage, refreshConversations]);

  // Navigate to voice chat
  const onVoicePress = useCallback(() => {
    router.push('/assistant');
  }, [router]);

  // Open past conversations drawer
  const onMenuPress = useCallback(() => {
    setDrawerVisible(true);
    refreshConversations();
  }, [refreshConversations]);

  // Close drawer
  const onCloseDrawer = useCallback(() => {
    setDrawerVisible(false);
  }, []);

  // Start a new conversation
  const onNewChatPress = useCallback(async () => {
    await startNewConversation();
    refreshConversations();
  }, [startNewConversation, refreshConversations]);

  // Load a past conversation
  const onSelectConversation = useCallback(async (convId: string) => {
    await loadConversation(convId);
    setDrawerVisible(false); // Proactively close drawer after selection
  }, [loadConversation]);

  const showLoadingOverlay = isLoadingHistory;

  return (
    <SafeAreaView style={[styles.container, { backgroundColor: colors.background }]}>
      {/* Premium Glassmorphic Header */}
      <View style={[styles.header, { borderColor: colors.border }]}>
        <View style={{ width: 38 }} />

        <View style={styles.headerCenter}>
          <View style={styles.activeTitleRow}>
            <Text style={[styles.headerTitle, { color: colors.text }]}>Jess</Text>
            <View style={[styles.activeDot, { backgroundColor: '#10b981' }]} />
          </View>
          <Text style={[styles.activeText, { color: colors.textMuted }]}>ONLINE</Text>
        </View>

        <TouchableOpacity
          style={[styles.headerButton, { backgroundColor: colors.surface, borderColor: colors.border }]}
          onPress={() => router.push('/(tabs)/settings')}
          activeOpacity={0.7}
        >
          <Ionicons name="settings-sharp" size={20} color={colors.textMuted} />
        </TouchableOpacity>
      </View>

      {/* Main Area */}
      <View style={styles.body}>
        {showLoadingOverlay ? (
          <View style={styles.loadingOverlay}>
            <ActivityIndicator size="large" color={colors.secondary} />
            <Text style={[styles.loadingOverlayText, { color: colors.textMuted }]}>Retrieving transcript...</Text>
          </View>
        ) : transcriptions.length === 0 ? (
          <View style={styles.emptyContainer}>
            <View style={[styles.assistantAvatar, { backgroundColor: 'rgba(34, 211, 238, 0.08)', borderColor: colors.border }]}>
              <Ionicons name="sparkles" size={28} color={colors.tertiary} />
            </View>
            <Text style={[styles.welcomeTitle, { color: colors.text }]}>Start a new workflow</Text>
            <Text style={[styles.welcomeSub, { color: colors.textMuted }]}>
              Ask Jess for insights on your projects, check goals, or sync financial budgets.
            </Text>
          </View>
        ) : (
          <ChatLog
            style={styles.chatLog}
            transcriptions={transcriptions}
            localParticipantIdentity={LOCAL_USER_IDENTITY}
          />
        )}

        {isLoading && !showLoadingOverlay && (
          <View style={styles.loadingContainer}>
            <ActivityIndicator size="small" color={colors.tertiary} style={{ marginRight: 8 }} />
            <Text style={[styles.loadingText, { color: colors.textMuted }]}>Jess is formulating a response...</Text>
          </View>
        )}
      </View>

      {/* Input chat bar */}
      <View style={styles.inputWrapper}>
        <ChatBar
          style={styles.chatBar}
          value={chatMessage}
          onChangeText={setChatMessage}
          onChatSend={onChatSend}
          onVoicePress={onVoicePress}
          disabled={isLoading || isLoadingHistory}
        />
      </View>

      <ConversationsDrawer
        visible={isDrawerVisible}
        onClose={onCloseDrawer}
        conversations={conversations}
        isLoading={isLoadingConversations}
        onSelectConversation={onSelectConversation}
        onRefresh={refreshConversations}
        currentConversationId={conversationId}
      />
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
  },
  header: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    paddingHorizontal: 20,
    paddingVertical: 14,
    borderBottomWidth: 1,
  },
  headerButton: {
    width: 38,
    height: 38,
    borderRadius: 12,
    borderWidth: 1,
    alignItems: 'center',
    justifyContent: 'center',
  },
  headerCenter: {
    flex: 1,
    alignItems: 'center',
  },
  headerTitle: {
    fontSize: 18,
    fontWeight: '700',
    letterSpacing: -0.2,
  },
  activeTitleRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 6,
  },
  activeDot: {
    width: 6,
    height: 6,
    borderRadius: 3,
    shadowColor: '#10b981',
    shadowOffset: { width: 0, height: 0 },
    shadowOpacity: 0.8,
    shadowRadius: 4,
    elevation: 1,
  },
  activeText: {
    fontSize: 9,
    fontWeight: '700',
    letterSpacing: 1.0,
    marginTop: 2,
  },
  errorText: {
    fontSize: 11,
    color: '#ffb4ab',
    fontWeight: '500',
    marginTop: 2,
  },
  body: {
    flex: 1,
  },
  chatLog: {
    flex: 1,
    width: '100%',
  },
  loadingOverlay: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
    padding: 24,
  },
  loadingOverlayText: {
    marginTop: 12,
    fontSize: 14,
  },
  loadingContainer: {
    flexDirection: 'row',
    alignItems: 'center',
    paddingHorizontal: 20,
    paddingVertical: 10,
    position: 'absolute',
    bottom: 0,
    left: 0,
    right: 0,
    backgroundColor: 'rgba(2, 6, 23, 0.85)',
  },
  loadingText: {
    fontSize: 13,
    fontStyle: 'italic',
  },
  emptyContainer: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
    paddingHorizontal: 32,
  },
  assistantAvatar: {
    width: 64,
    height: 64,
    borderRadius: 24,
    borderWidth: 1,
    alignItems: 'center',
    justifyContent: 'center',
    marginBottom: 20,
  },
  welcomeTitle: {
    fontSize: 18,
    fontWeight: '700',
    marginBottom: 8,
  },
  welcomeSub: {
    fontSize: 13,
    textAlign: 'center',
    lineHeight: 20,
  },
  inputWrapper: {
    paddingHorizontal: 16,
    paddingBottom: Platform.OS === 'ios' ? 96 : 84, // Ensure inputs completely clear the floating tabbar
    paddingTop: 10,
  },
  chatBar: {
    width: '100%',
  },
});
