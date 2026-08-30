import React, { useState, useCallback } from 'react';
import {
  StyleSheet,
  View,
  ScrollView,
  StyleProp,
  ViewStyle,
  TouchableOpacity,
  Image,
  Text,
} from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { VoiceOrb } from './VoiceOrb';
import MicControl from './MicControl';
import ChatBar from './ChatBar';
import ChatLog from './ChatLog';
import AgentControls from './AgentControls';
import { useLocalParticipant, useVoiceAssistant } from '@livekit/components-react';
import { Transcription } from '@/hooks/useDataStreamTranscriptions';
import { useAudioLevel } from '@/hooks/useAudioLevel';

type DashboardProps = {
  style?: StyleProp<ViewStyle>;
  isAgentActive: boolean;
  isConnecting: boolean;
  onStartAgent: () => void;
  onStopAgent: () => void;
  onChatSend: (message: string) => void;
  transcriptions?: Transcription[];
};

// Wrapper component for MicControl that only works when agent is active
function MicControlWrapper({ isAgentActive }: { isAgentActive: boolean }) {
  if (!isAgentActive) {
    // Show disabled mic button when agent is not active (without LiveKit hooks)
    return (
      <View style={styles.micContainer}>
        <TouchableOpacity
          style={[
            styles.disabledMicButton,
            {
              width: 80,
              height: 80,
              borderRadius: 40,
            },
          ]}
          disabled={true}
        >
          <Image
            style={{ width: 32, height: 32, tintColor: '#666666' }}
            source={require('@/assets/images/mic_off_24dp.png')}
          />
        </TouchableOpacity>
      </View>
    );
  }

  return <MicControlConnected />;
}

function MicControlConnected() {
  const { localParticipant, isMicrophoneEnabled } = useLocalParticipant();

  const onMicClick = useCallback(() => {
    localParticipant.setMicrophoneEnabled(!isMicrophoneEnabled);
  }, [isMicrophoneEnabled, localParticipant]);

  return (
    <View style={styles.micContainer}>
      <MicControl
        isMicEnabled={isMicrophoneEnabled}
        onMicClick={onMicClick}
        size="large"
      />
    </View>
  );
}

function ChatLogWrapper({ 
  style, 
  transcriptions 
}: { 
  style: StyleProp<ViewStyle>; 
  transcriptions: Transcription[];
}) {
  const { localParticipant } = useLocalParticipant();
  
  return (
    <ChatLog
      style={style}
      transcriptions={transcriptions}
      localParticipantIdentity={localParticipant.identity}
    />
  );
}

function VoiceOrbWrapper({ 
  isAgentActive 
}: { 
  isAgentActive: boolean;
}) {
  // Get audio levels - try agent first, fallback to local
  let agentAudioLevel = 0;
  let localAudioLevel = 0;
  let mode: 'listening' | 'speaking' | 'processing' = 'listening';
  
  try {
    agentAudioLevel = useAudioLevel('agent');
    localAudioLevel = useAudioLevel('local');
    const { state } = useVoiceAssistant();
    
    // Determine mode based on state and audio levels
    // State can be: 'disconnected' | 'connecting' | 'initializing' | 'listening' | 'thinking' | 'speaking'
    if (state === 'speaking' || agentAudioLevel > 0.1) {
      mode = 'speaking';
    } else if (state === 'thinking' || state === 'connecting' || state === 'initializing') {
      mode = 'processing';
    } else {
      mode = 'listening';
    }
  } catch (error) {
    // Not in LiveKitRoom context, use defaults
  }
  
  // Use agent audio level if available, otherwise use local
  const audioLevel = agentAudioLevel > 0 ? agentAudioLevel : localAudioLevel;
  
  return (
    <VoiceOrb
      audioLevel={isAgentActive ? audioLevel : 0}
      mode={isAgentActive ? mode : 'listening'}
    />
  );
}

export default function Dashboard({
  style,
  isAgentActive,
  isConnecting,
  onStartAgent,
  onStopAgent,
  onChatSend,
  transcriptions = [],
}: DashboardProps) {
  const [chatMessage, setChatMessage] = useState('');

  const handleChatSend = useCallback(
    (message: string) => {
      if (message.trim()) {
        onChatSend(message);
        setChatMessage('');
      }
    },
    [onChatSend]
  );

  return (
    <SafeAreaView style={[style, styles.container]}>
      <ScrollView
        contentContainerStyle={styles.scrollContent}
        showsVerticalScrollIndicator={false}
      >
        {/* Voice Orb */}
        <View style={styles.orbContainer}>
          {isAgentActive ? (
            <VoiceOrbWrapper isAgentActive={isAgentActive} />
          ) : (
            <VoiceOrb audioLevel={0} mode="listening" />
          )}
        </View>

        {/* Agent Controls */}
        <View style={styles.controlsContainer}>
          <AgentControls
            isAgentActive={isAgentActive}
            isConnecting={isConnecting}
            onStartAgent={onStartAgent}
            onStopAgent={onStopAgent}
          />
        </View>

        {/* Mic Control */}
        <MicControlWrapper isAgentActive={isAgentActive} />

        {/* Chat UI */}
        <View style={styles.chatContainer}>
          {isAgentActive ? (
            <ChatLogWrapper
              style={styles.chatLog}
              transcriptions={transcriptions}
            />
          ) : (
            <View style={styles.emptyChatLog}>
              <Text style={styles.emptyChatText}>
                Start the agent to begin chatting
              </Text>
            </View>
          )}
          <ChatBar
            style={styles.chatBar}
            value={chatMessage}
            onChangeText={setChatMessage}
            onChatSend={handleChatSend}
            disabled={!isAgentActive}
          />
        </View>
      </ScrollView>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: '#000000',
  },
  scrollContent: {
    flexGrow: 1,
    paddingHorizontal: 16,
    paddingTop: 24,
    paddingBottom: 16,
  },
  orbContainer: {
    alignItems: 'center',
    justifyContent: 'center',
    paddingVertical: 32,
    minHeight: 250,
  },
  controlsContainer: {
    width: '100%',
    marginBottom: 24,
  },
  micContainer: {
    alignItems: 'center',
    marginBottom: 24,
  },
  chatContainer: {
    flex: 1,
    width: '100%',
  },
  chatLog: {
    flex: 1,
    marginBottom: 16,
    minHeight: 200,
  },
  chatBar: {
    marginBottom: 8,
  },
  disabledMicButton: {
    alignItems: 'center',
    justifyContent: 'center',
    backgroundColor: '#131313',
    borderWidth: 2,
    borderColor: '#202020',
    opacity: 0.5,
  },
  emptyChatLog: {
    flex: 1,
    minHeight: 200,
    alignItems: 'center',
    justifyContent: 'center',
    marginBottom: 16,
  },
  emptyChatText: {
    color: '#666666',
    fontSize: 16,
  },
});

