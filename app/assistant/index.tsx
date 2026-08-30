import React, { useCallback, useEffect, useState, useRef } from 'react';
import {
  StyleSheet,
  View,
  Text,
  TouchableOpacity,
  ActivityIndicator,
  Animated,
  Platform,
  FlatList,
  Easing,
} from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { useRouter } from 'expo-router';
import { Ionicons, MaterialIcons } from '@expo/vector-icons';
import { RoomEvent, ConnectionState, DisconnectReason } from 'livekit-client';
import {
  AudioSession,
  LiveKitRoom,
  useIOSAudioManagement,
  useRoomContext,
} from '@livekit/react-native';
import { useLocalParticipant, useParticipants } from '@livekit/components-react';
import { useConnectionDetails, fetchToken } from '@/hooks/useConnectionDetails';
import useDataStreamTranscriptions, { Transcription } from '@/hooks/useDataStreamTranscriptions';
import { Colors } from '@/constants/Colors';

const LOCAL_USER_IDENTITY = 'user';

export default function AssistantScreen() {
  const [isAgentActive, setIsAgentActive] = useState(false);
  const [isConnecting, setIsConnecting] = useState(false);
  const [connectionDetails, setConnectionDetails] = useState<
    { url: string; token: string } | undefined
  >(undefined);
  const colors = Colors.dark; // Stitch Dark first

  // Start the audio session on mount
  useEffect(() => {
    console.log('[AssistantScreen] Initializing audio session...');
    let start = async () => {
      try {
        await AudioSession.startAudioSession();
      } catch (error) {
        console.error('[AssistantScreen] Failed to start audio session:', error);
      }
    };

    start();
    return () => {
      console.log('[AssistantScreen] Stopping audio session...');
      AudioSession.stopAudioSession();
    };
  }, []);

  // Proactively auto-trigger call session on mount to bypass setup screen immediately
  useEffect(() => {
    handleStartAgent();
  }, [handleStartAgent]);

  const handleStartAgent = useCallback(async () => {
    setIsConnecting(true);
    try {
      const details = await fetchToken();
      if (details) {
        setConnectionDetails(details);
        setIsAgentActive(true);
      } else {
        console.error('Failed to fetch connection details');
      }
    } catch (error) {
      console.error('Error starting agent:', error);
    } finally {
      setIsConnecting(false);
    }
  }, []);

  const handleStopAgent = useCallback(() => {
    setIsAgentActive(false);
    setConnectionDetails(undefined);
  }, []);

  // Pre-call (Setup) screen
  if (!isAgentActive || !connectionDetails) {
    return (
      <SafeAreaView style={[styles.container, { backgroundColor: colors.background }]}>
        {/* Header */}
        <View style={[styles.setupHeader, { borderColor: colors.border }]}>
          <TouchableOpacity
            style={[styles.backButton, { backgroundColor: colors.surface, borderColor: colors.border }]}
            onPress={() => handleStopAgent()}
            disabled={true} // Top-level screen
            activeOpacity={0.7}
          >
            {/* Disabled spacer */}
            <Ionicons name="sparkles-outline" size={18} color={colors.tertiary} />
          </TouchableOpacity>
          <Text style={[styles.setupTitle, { color: colors.text }]}>Voice Assistant</Text>
          <View style={{ width: 38 }} />
        </View>

        {/* Content widget */}
        <View style={styles.setupBody}>
          <View style={[styles.welcomeCard, { backgroundColor: colors.surfaceGlass, borderColor: colors.border }]}>
            <View style={[styles.orbPulseWrapper, { backgroundColor: 'rgba(99, 102, 241, 0.08)' }]}>
              <View style={[styles.orbPulse, { backgroundColor: colors.secondary }]} />
            </View>
            <Text style={[styles.setupCardTitle, { color: colors.text }]}>Cognitive Partner</Text>
            <Text style={[styles.setupCardSub, { color: colors.textMuted }]}>
              Jess is ready to listen, parse notes, and complete checkups in real-time.
            </Text>
          </View>

          {/* Action Trigger */}
          <TouchableOpacity
            style={[
              styles.startCallButton,
              { backgroundColor: colors.secondary },
              isConnecting && styles.startCallDisabled,
            ]}
            onPress={handleStartAgent}
            disabled={isConnecting}
            activeOpacity={0.8}
          >
            {isConnecting ? (
              <ActivityIndicator color="#fff" />
            ) : (
              <>
                <Ionicons name="mic-outline" size={20} color="#fff" style={{ marginRight: 8 }} />
                <Text style={styles.startCallText}>Establish Session</Text>
              </>
            )}
          </TouchableOpacity>
        </View>
      </SafeAreaView>
    );
  }

  return (
    <LiveKitRoom
      serverUrl={connectionDetails.url}
      token={connectionDetails.token}
      connect={true}
      audio={true}
      video={false}
    >
      <RoomView
        isAgentActive={isAgentActive}
        onStopAgent={handleStopAgent}
      />
    </LiveKitRoom>
  );
}

// Full Call UI Screen (LiveKit connected state)
const RoomView = ({
  isAgentActive,
  onStopAgent,
}: {
  isAgentActive: boolean;
  onStopAgent: () => void;
}) => {
  const router = useRouter();
  const room = useRoomContext();
  const colors = Colors.dark;
  useIOSAudioManagement(room, true);

  const { localParticipant, isMicrophoneEnabled, isCameraEnabled } = useLocalParticipant();
  const localParticipantIdentity = localParticipant.identity;
  const participants = useParticipants();

  // Transcriptions Stream
  const transcriptionState = useDataStreamTranscriptions();
  const addTranscription = transcriptionState.addTranscription;

  // Derive the active visual state: 'connecting' | 'waking' | 'connected'
  const roomState = room.state; // 'connecting' | 'connected' | 'disconnected'
  const isAgentPresent = participants.some(p => {
    const id = p.identity.toLowerCase();
    return id.includes('jess') || id.includes('jasmine') || id.startsWith('agent-') || id === 'agent';
  });

  let visualState: 'connecting' | 'waking' | 'connected' = 'connecting';
  if (roomState === 'connecting') {
    visualState = 'connecting';
  } else if (roomState === 'connected' && !isAgentPresent) {
    visualState = 'waking';
  } else if (roomState === 'connected' && isAgentPresent) {
    visualState = 'connected';
  }

  // Log lifecycle stage transitions driven by the room state and participant streams
  useEffect(() => {
    const participantList = participants.map(p => `${p.identity} (${p.connectionQuality || 'unknown'})`);
    console.log(
      `[VoiceStream] [STAGE] visualState: "${visualState.toUpperCase()}" | ` +
      `LiveKit roomState: "${roomState}" | ` +
      `isAgentPresent: ${isAgentPresent} | ` +
      `participantsCount: ${participants.length} | ` +
      `activeRoomParticipants: [${participantList.join(', ')}]`
    );
  }, [visualState, roomState, isAgentPresent, participants]);

  // Animated voice orb layers (aligned exactly with Stitch CSS behavior)
  const spinAnim1 = useRef(new Animated.Value(0)).current;
  const spinAnim2 = useRef(new Animated.Value(0)).current;
  const pulseScale3 = useRef(new Animated.Value(1)).current;
  const pulseOpacity3 = useRef(new Animated.Value(0.8)).current;
  const pulseScale4 = useRef(new Animated.Value(1)).current;
  const pulseOpacity4 = useRef(new Animated.Value(0.8)).current;

  // Additional animations for transition states
  const breathScale = useRef(new Animated.Value(1)).current;
  const statusPulse = useRef(new Animated.Value(1)).current;

  useEffect(() => {
    // 1. Layer 1 Rotation (linear, 20s infinite, no pulse)
    const spin1Loop = Animated.loop(
      Animated.timing(spinAnim1, {
        toValue: 1,
        duration: 20000,
        easing: Easing.linear,
        useNativeDriver: true,
      })
    );
    spin1Loop.start();

    // 2. Layer 2 Reverse Rotation (linear, 15s infinite, no pulse)
    const spin2Loop = Animated.loop(
      Animated.timing(spinAnim2, {
        toValue: 1,
        duration: 15000,
        easing: Easing.linear,
        useNativeDriver: true,
      })
    );
    spin2Loop.start();

    // 3. Layer 3 Pulse (scale 1 -> 1.05 -> 1, opacity 0.8 -> 1 -> 0.8, 3s duration, ease-in-out)
    const pulse3 = Animated.parallel([
      Animated.sequence([
        Animated.timing(pulseScale3, {
          toValue: 1.05,
          duration: 1500,
          easing: Easing.inOut(Easing.ease),
          useNativeDriver: true,
        }),
        Animated.timing(pulseScale3, {
          toValue: 1.0,
          duration: 1500,
          easing: Easing.inOut(Easing.ease),
          useNativeDriver: true,
        }),
      ]),
      Animated.sequence([
        Animated.timing(pulseOpacity3, {
          toValue: 1.0,
          duration: 1500,
          easing: Easing.inOut(Easing.ease),
          useNativeDriver: true,
        }),
        Animated.timing(pulseOpacity3, {
          toValue: 0.8,
          duration: 1500,
          easing: Easing.inOut(Easing.ease),
          useNativeDriver: true,
        }),
      ]),
    ]);
    const pulse3Loop = Animated.loop(pulse3);
    pulse3Loop.start();

    // 4. Layer 4 Pulse (scale 1 -> 1.05 -> 1, opacity 0.8 -> 1 -> 0.8, 2s duration, ease-in-out, delayed by 500ms)
    const pulse4 = Animated.parallel([
      Animated.sequence([
        Animated.timing(pulseScale4, {
          toValue: 1.05,
          duration: 1000,
          easing: Easing.inOut(Easing.ease),
          useNativeDriver: true,
        }),
        Animated.timing(pulseScale4, {
          toValue: 1.0,
          duration: 1000,
          easing: Easing.inOut(Easing.ease),
          useNativeDriver: true,
        }),
      ]),
      Animated.sequence([
        Animated.timing(pulseOpacity4, {
          toValue: 1.0,
          duration: 1000,
          easing: Easing.inOut(Easing.ease),
          useNativeDriver: true,
        }),
        Animated.timing(pulseOpacity4, {
          toValue: 0.8,
          duration: 1000,
          easing: Easing.inOut(Easing.ease),
          useNativeDriver: true,
        }),
      ]),
    ]);
    const pulse4Loop = Animated.loop(pulse4);

    // Apply the 500ms initial offset delay to Layer 4's pulse
    const delayTimeout = setTimeout(() => {
      pulse4Loop.start();
    }, 500);

    return () => {
      spin1Loop.stop();
      spin2Loop.stop();
      pulse3Loop.stop();
      pulse4Loop.stop();
      clearTimeout(delayTimeout);
    };
  }, []);

  // 5. Breathing pulse loop triggered exclusively during the 'waking' state
  useEffect(() => {
    let breathingLoop: Animated.CompositeAnimation | null = null;
    if (visualState === 'waking') {
      breathingLoop = Animated.loop(
        Animated.sequence([
          Animated.timing(breathScale, {
            toValue: 1.05,
            duration: 2000,
            easing: Easing.inOut(Easing.ease),
            useNativeDriver: true,
          }),
          Animated.timing(breathScale, {
            toValue: 0.95,
            duration: 2000,
            easing: Easing.inOut(Easing.ease),
            useNativeDriver: true,
          }),
        ])
      );
      breathingLoop.start();
    } else {
      breathScale.setValue(1);
    }
    return () => {
      if (breathingLoop) {
        breathingLoop.stop();
      }
    };
  }, [visualState]);

  // 6. Fast pulse loop to animate the cyan status dot during 'connected' state
  useEffect(() => {
    let pulseLoop: Animated.CompositeAnimation | null = null;
    if (visualState === 'connected') {
      pulseLoop = Animated.loop(
        Animated.sequence([
          Animated.timing(statusPulse, {
            toValue: 0.4,
            duration: 1000,
            useNativeDriver: true,
          }),
          Animated.timing(statusPulse, {
            toValue: 1.0,
            duration: 1000,
            useNativeDriver: true,
          }),
        ])
      );
      pulseLoop.start();
    } else {
      statusPulse.setValue(1);
    }
    return () => {
      if (pulseLoop) {
        pulseLoop.stop();
      }
    };
  }, [visualState]);

  const spin1 = spinAnim1.interpolate({
    inputRange: [0, 1],
    outputRange: ['0deg', '360deg'],
  });

  const spin2 = spinAnim2.interpolate({
    inputRange: [0, 1],
    outputRange: ['360deg', '0deg'],
  });

  const handleStopAgent = useCallback(() => {
    try {
      room.disconnect();
    } catch (e) {
      console.warn('Error during disconnect:', e);
    }
    onStopAgent();
  }, [room, onStopAgent]);

  // Mic controller toggle
  const toggleMic = useCallback(() => {
    localParticipant.setMicrophoneEnabled(!isMicrophoneEnabled);
  }, [isMicrophoneEnabled, localParticipant]);

  // Video controller placeholder toggle
  const toggleCamera = useCallback(() => {
    localParticipant.setCameraEnabled(!isCameraEnabled);
  }, [isCameraEnabled, localParticipant]);

  const getStatusLabel = () => {
    if (visualState === 'connecting') return 'CONNECTING...';
    if (visualState === 'waking') return 'COMPILING CONTEXT...';
    return 'JESS IS LISTENING';
  };

  const getStatusDotColor = () => {
    if (visualState === 'connected') return colors.tertiary; // Cyan
    return '#45464D'; // Desaturated gray
  };

  const getStatusTextColor = () => {
    if (visualState === 'connected') return colors.text;
    return colors.textMuted;
  };

  // Determine standard properties for each layer based on derived visual state
  const getOrbOpacity = () => {
    if (visualState === 'connecting') return 0.1;
    if (visualState === 'waking') return 0.4;
    return 1.0;
  };

  const getLayerColor = (layerNum: number) => {
    const isDesaturated = visualState !== 'connected';
    if (isDesaturated) {
      if (layerNum === 1 || layerNum === 2) return '#45464D';
      if (layerNum === 3) return colors.surfaceContainer;
      return '#35343B';
    }
    // Connected (active) state colors
    if (layerNum === 1 || layerNum === 2) return colors.primary;
    if (layerNum === 3) return colors.secondary;
    return colors.primary;
  };

  return (
    <SafeAreaView style={[styles.container, { backgroundColor: colors.background }]}>
      {/* Top Status Indicator */}
      <View style={styles.topStatusHeader}>
        <View style={styles.statusIndicatorRow}>
          <Animated.View 
            style={[
              styles.statusDot, 
              { 
                backgroundColor: getStatusDotColor(), 
                opacity: visualState === 'connected' ? statusPulse : 1 
              }
            ]} 
          />
          <Text style={[styles.statusTextLabel, { color: getStatusTextColor() }]}>
            {getStatusLabel()}
          </Text>
        </View>
      </View>

      {/* 4-Layer Morphing Liquid Orb visualizer */}
      <View style={[styles.orbContainer, { opacity: getOrbOpacity() }]}>
        <Animated.View 
          style={[
            styles.orbCanvas, 
            { 
              transform: [{ scale: visualState === 'waking' ? breathScale : 1 }] 
            }
          ]}
        >
          {/* Layer 1: Outermost shape (linear rotate 20s clockwise, no pulse) */}
          <Animated.View
            style={[
              styles.orbLayer1,
              {
                backgroundColor: getLayerColor(1),
                opacity: 0.05,
                transform: [
                  { rotate: visualState === 'connected' ? spin1 : '0deg' }
                ],
              },
            ]}
          />
          {/* Layer 2: Inner transparent (linear rotate 15s counter-clockwise, no pulse) */}
          <Animated.View
            style={[
              styles.orbLayer2,
              {
                backgroundColor: getLayerColor(2),
                opacity: 0.1,
                transform: [
                  { rotate: visualState === 'connected' ? spin2 : '0deg' }
                ],
              },
            ]}
          />
          {/* Layer 3: Solid muted squircle (pulse scale and opacity, 3s ease-in-out, no rotate) */}
          <Animated.View
            style={[
              styles.orbLayer3,
              {
                backgroundColor: getLayerColor(3),
                opacity: visualState === 'connected' ? pulseOpacity3 : 0.9,
                transform: [{ scale: visualState === 'connected' ? pulseScale3 : 1 }],
              },
            ]}
          />
          {/* Layer 4: Innermost solid circle (pulse scale and opacity, 2s ease-in-out with 0.5s delay) */}
          <Animated.View
            style={[
              styles.orbLayer4,
              {
                backgroundColor: getLayerColor(4),
                shadowColor: colors.secondary,
                opacity: visualState === 'connected' ? pulseOpacity4 : 1.0,
                transform: [{ scale: visualState === 'connected' ? pulseScale4 : 1 }],
              },
            ]}
          >
            {visualState === 'connecting' ? (
              <ActivityIndicator size="small" color="#F8FAFC" />
            ) : visualState === 'waking' ? (
              <View style={{ width: 4, height: 4, borderRadius: 2, backgroundColor: '#F8FAFC', opacity: 0.5 }} />
            ) : (
              <MaterialIcons name="graphic-eq" size={32} color="#020617" />
            )}
          </Animated.View>
        </Animated.View>
      </View>

      {/* Real-time transcription flatlist (fades smoothly and blocks interactions until fully connected) */}
      <View 
        style={[
          styles.transcriptContainer, 
          { opacity: visualState === 'connected' ? 1 : 0 }
        ]}
        pointerEvents={visualState === 'connected' ? 'auto' : 'none'}
      >
        <FlatList
          data={transcriptionState.transcriptions.slice(0, 5)}
          keyExtractor={(item, index) => index.toString()}
          showsVerticalScrollIndicator={false}
          inverted
          contentContainerStyle={styles.transcriptList}
          renderItem={({ item }) => {
            const isUser = item.identity === localParticipantIdentity;
            return (
              <View style={[styles.bubbleWrapper, isUser ? styles.bubbleRight : styles.bubbleLeft]}>
                {isUser ? (
                  <Text style={[styles.userTranscriptText, { color: colors.textMuted }]}>
                    "{item.segment.text}"
                  </Text>
                ) : (
                  <View style={[styles.assistantResponseCard, { backgroundColor: colors.surface, borderColor: colors.border, borderLeftColor: colors.tertiary }]}>
                    <View style={styles.assistantCardHeader}>
                      <Ionicons name="sparkles" size={12} color={colors.tertiary} style={{ marginRight: 6 }} />
                      <Text style={[styles.assistantCardHeading, { color: colors.tertiary }]}>JESS</Text>
                    </View>
                    <Text style={[styles.assistantResponseText, { color: colors.text }]}>
                      {item.segment.text}
                    </Text>
                  </View>
                )}
              </View>
            );
          }}
          ListEmptyComponent={
            <View style={styles.emptyTranscript}>
              <Text style={[styles.emptyTranscriptText, { color: colors.textMuted }]}>
                Awaiting cognitive voice input...
              </Text>
            </View>
          }
        />
      </View>

      {/* Bottom Controls Area */}
      <View style={styles.bottomControlsContainer}>
        {/* End Call Button */}
        <TouchableOpacity
          style={[styles.stitchEndCallButton, { backgroundColor: colors.surface, borderColor: colors.border }]}
          onPress={handleStopAgent}
          activeOpacity={0.8}
        >
          <Ionicons name="close" size={32} color={colors.text} />
        </TouchableOpacity>

        {/* Type instead pill button */}
        <TouchableOpacity
          style={[styles.typeInsteadButton, { borderColor: colors.border }]}
          onPress={() => {
            handleStopAgent();
            router.push('/chat');
          }}
          activeOpacity={0.8}
        >
          <MaterialIcons name="keyboard" size={14} color={colors.textMuted} style={{ marginRight: 6 }} />
          <Text style={[styles.typeInsteadText, { color: colors.textMuted }]}>TYPE INSTEAD</Text>
        </TouchableOpacity>
      </View>
    </SafeAreaView>
  );
};

const styles = StyleSheet.create({
  container: {
    flex: 1,
  },
  setupHeader: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    paddingHorizontal: 20,
    paddingVertical: 14,
    borderBottomWidth: 1,
  },
  setupTitle: {
    fontSize: 18,
    fontWeight: '700',
    letterSpacing: -0.2,
  },
  backButton: {
    width: 38,
    height: 38,
    borderRadius: 12,
    borderWidth: 1,
    alignItems: 'center',
    justifyContent: 'center',
  },
  setupBody: {
    flex: 1,
    padding: 24,
    justifyContent: 'center',
    alignItems: 'center',
  },
  welcomeCard: {
    width: '100%',
    borderRadius: 24,
    borderWidth: 1,
    padding: 32,
    alignItems: 'center',
    marginBottom: 36,
  },
  setupCardTitle: {
    fontSize: 20,
    fontWeight: '700',
    marginBottom: 8,
  },
  setupCardSub: {
    fontSize: 13,
    textAlign: 'center',
    lineHeight: 20,
  },
  orbPulseWrapper: {
    width: 80,
    height: 80,
    borderRadius: 40,
    alignItems: 'center',
    justifyContent: 'center',
    marginBottom: 24,
  },
  orbPulse: {
    width: 40,
    height: 40,
    borderRadius: 20,
    shadowColor: '#6366f1',
    shadowOffset: { width: 0, height: 4 },
    shadowOpacity: 0.6,
    shadowRadius: 10,
  },
  startCallButton: {
    width: '100%',
    height: 54,
    borderRadius: 9999, // Pill shape
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    ...Platform.select({
      ios: {
        shadowColor: '#6366f1',
        shadowOffset: { width: 0, height: 4 },
        shadowOpacity: 0.25,
        shadowRadius: 8,
      },
      android: {
        elevation: 3,
      },
    }),
  },
  startCallDisabled: {
    opacity: 0.6,
  },
  startCallText: {
    color: '#fff',
    fontSize: 15,
    fontWeight: '600',
  },
  topStatusHeader: {
    paddingTop: 36,
    paddingBottom: 16,
    alignItems: 'center',
  },
  statusIndicatorRow: {
    flexDirection: 'row',
    alignItems: 'center',
    opacity: 0.8,
  },
  statusDot: {
    width: 8,
    height: 8,
    borderRadius: 4,
    marginRight: 8,
  },
  statusTextLabel: {
    fontSize: 11,
    fontWeight: '600',
    letterSpacing: 1.5,
  },
  orbContainer: {
    height: '45%',
    justifyContent: 'center',
    alignItems: 'center',
  },
  orbCanvas: {
    width: 256,
    height: 256,
    position: 'relative',
    alignItems: 'center',
    justifyContent: 'center',
  },
  orbLayer1: {
    position: 'absolute',
    width: 256,
    height: 256,
    borderRadius: 40,
  },
  orbLayer2: {
    position: 'absolute',
    width: 208,
    height: 208,
    borderRadius: 32,
  },
  orbLayer3: {
    position: 'absolute',
    width: 160,
    height: 160,
    borderRadius: 28,
  },
  orbLayer4: {
    position: 'absolute',
    width: 128,
    height: 128,
    borderRadius: 64,
    alignItems: 'center',
    justifyContent: 'center',
    ...Platform.select({
      ios: {
        shadowOffset: { width: 0, height: 4 },
        shadowOpacity: 0.3,
        shadowRadius: 8,
      },
      android: {
        elevation: 4,
      },
    }),
  },
  transcriptContainer: {
    flex: 1,
    paddingHorizontal: 24,
  },
  transcriptList: {
    paddingBottom: 24,
  },
  bubbleWrapper: {
    width: '100%',
    marginVertical: 8,
  },
  bubbleLeft: {
    alignItems: 'flex-start',
  },
  bubbleRight: {
    alignItems: 'flex-end',
  },
  userTranscriptText: {
    fontSize: 16,
    fontStyle: 'italic',
    lineHeight: 24,
    opacity: 0.8,
    textAlign: 'right',
    maxWidth: '85%',
  },
  assistantResponseCard: {
    borderWidth: 1,
    borderLeftWidth: 3,
    borderRadius: 12,
    borderTopLeftRadius: 0,
    padding: 16,
    maxWidth: '90%',
  },
  assistantCardHeader: {
    flexDirection: 'row',
    alignItems: 'center',
    marginBottom: 6,
  },
  assistantCardHeading: {
    fontSize: 11,
    fontWeight: '700',
    letterSpacing: 1.0,
  },
  assistantResponseText: {
    fontSize: 15,
    lineHeight: 22,
  },
  emptyTranscript: {
    alignItems: 'center',
    justifyContent: 'center',
    paddingVertical: 32,
  },
  emptyTranscriptText: {
    fontSize: 13,
    fontStyle: 'italic',
  },
  bottomControlsContainer: {
    width: '100%',
    alignItems: 'center',
    paddingBottom: Platform.OS === 'ios' ? 36 : 24,
    paddingTop: 16,
    gap: 16,
  },
  stitchEndCallButton: {
    width: 72,
    height: 72,
    borderRadius: 36,
    borderWidth: 1,
    alignItems: 'center',
    justifyContent: 'center',
    ...Platform.select({
      ios: {
        shadowColor: '#000',
        shadowOffset: { width: 0, height: 4 },
        shadowOpacity: 0.2,
        shadowRadius: 8,
      },
      android: {
        elevation: 2,
      },
    }),
  },
  typeInsteadButton: {
    flexDirection: 'row',
    alignItems: 'center',
    borderWidth: 1,
    borderRadius: 9999,
    paddingHorizontal: 20,
    paddingVertical: 10,
  },
  typeInsteadText: {
    fontSize: 11,
    fontWeight: '600',
    letterSpacing: 1.2,
  },
});
