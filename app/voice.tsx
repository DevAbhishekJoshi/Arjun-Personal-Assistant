import {
    Animated,
    Dimensions,
    StyleSheet,
    useAnimatedValue,
    View,
    ViewStyle,
} from 'react-native';

import React, { useCallback, useEffect, useState } from 'react';
import {
    AudioSession,
    LiveKitRoom,
    useIOSAudioManagement,
    useLocalParticipant,
    useParticipantTracks,
    useRoomContext,
    VideoTrack,
} from '@livekit/react-native';
import { ConnectionDetails, fetchToken } from '@/hooks/useConnectionDetails';
import { SafeAreaView } from 'react-native-safe-area-context';
import ControlBar from './assistant/ui/ControlBar';
import ChatBar from './assistant/ui/ChatBar';
import ChatLog from './assistant/ui/ChatLog';
import AgentVisualization from './assistant/ui/AgentVisualization';
import useDataStreamTranscriptions from '@/hooks/useDataStreamTranscriptions';
import { Track } from 'livekit-client';
import {
    Image,
    Text,
    TouchableOpacity,
    ActivityIndicator,
} from 'react-native';
import { useRouter } from 'expo-router';
import { useAuth } from '@/contexts/AuthContext';

export default function VoiceScreen() {
    const router = useRouter();
    const { user } = useAuth();
    const [isConnecting, setConnecting] = useState(false);
    const [connectionDetails, setConnectionDetails] = useState<
        ConnectionDetails | undefined
    >(undefined);
    const [isConnected, setIsConnected] = useState(false);

    // Get user identifier for LiveKit connection
    const userId = user?.id?.toString() || user?.email || 'default_user';
    console.log(userId);

    // Start the audio session when connected.
    useEffect(() => {
        if (isConnected) {
            let start = async () => {
                console.log('Starting audio session');
                await AudioSession.startAudioSession();
            };
            start();
            return () => {
                AudioSession.stopAudioSession();
            };
        }
    }, [isConnected]);

    // Fetch token when we're connecting.
    useEffect(() => {
        if (isConnecting) {
            console.log('[VoiceScreen] Fetching token for user:', userId);
            fetchToken(userId).then((details) => {
                console.log(details);
                setConnectionDetails(details);
                if (!details) {
                    setConnecting(false);
                } else {
                    setIsConnected(true);
                    setConnecting(false);
                }
            });
        }
    }, [isConnecting, userId]);

    const handleDisconnect = useCallback(() => {
        setIsConnected(false);
        setConnectionDetails(undefined);
        // Navigate back to chat
        router.back();
    }, [router]);

    // Auto-connect when entering the voice screen
    useEffect(() => {
        setConnecting(true);
    }, []);

    // Show connecting screen
    if (!isConnected || !connectionDetails) {
        return (
            <SafeAreaView style={styles.container}>
                <View style={styles.content}>
                    <Image
                        style={styles.logo}
                        source={require('../assets/images/start-logo.png')}
                    />
                    <ActivityIndicator
                        size="large"
                        color="#002CF2"
                        style={styles.activityIndicator}
                    />
                    <Text style={styles.text}>Connecting to Voice Assistant...</Text>

                    <TouchableOpacity
                        onPress={() => router.back()}
                        style={styles.cancelButton}
                        activeOpacity={0.7}
                    >
                        <Text style={styles.cancelButtonText}>Cancel</Text>
                    </TouchableOpacity>
                </View>
            </SafeAreaView>
        );
    }

    // Show assistant UI when connected
    return (
        <SafeAreaView style={styles.assistantContainer}>
            <LiveKitRoom
                serverUrl={connectionDetails?.url}
                token={connectionDetails?.token}
                connect={isConnected}
                audio={true}
                video={false}
            >
                <RoomView onDisconnect={handleDisconnect} />
            </LiveKitRoom>
        </SafeAreaView>
    );
}

const RoomView = ({ onDisconnect }: { onDisconnect: () => void }) => {
    const room = useRoomContext();
    useIOSAudioManagement(room, true);

    const {
        isMicrophoneEnabled,
        isCameraEnabled,
        isScreenShareEnabled,
        cameraTrack: localCameraTrack,
        localParticipant,
    } = useLocalParticipant();
    const localParticipantIdentity = localParticipant.identity;

    const localScreenShareTrack = useParticipantTracks(
        [Track.Source.ScreenShare],
        localParticipantIdentity
    );

    const localVideoTrack =
        localCameraTrack && isCameraEnabled
            ? {
                participant: localParticipant,
                publication: localCameraTrack,
                source: Track.Source.Camera,
            }
            : localScreenShareTrack.length > 0 && isScreenShareEnabled
                ? localScreenShareTrack[0]
                : null;

    // Transcriptions
    const transcriptionState = useDataStreamTranscriptions();
    const addTranscription = transcriptionState.addTranscription;
    const [isChatEnabled, setChatEnabled] = useState(false);
    const [chatMessage, setChatMessage] = useState('');

    const onChatSend = useCallback(
        (message: string) => {
            addTranscription(localParticipantIdentity, message);
            setChatMessage('');
        },
        [localParticipantIdentity, addTranscription, setChatMessage]
    );

    // Control callbacks
    const onMicClick = useCallback(() => {
        localParticipant.setMicrophoneEnabled(!isMicrophoneEnabled);
    }, [isMicrophoneEnabled, localParticipant]);
    const onCameraClick = useCallback(() => {
        localParticipant.setCameraEnabled(!isCameraEnabled);
    }, [isCameraEnabled, localParticipant]);
    const onScreenShareClick = useCallback(() => {
        localParticipant.setScreenShareEnabled(!isScreenShareEnabled);
    }, [isScreenShareEnabled, localParticipant]);
    const onChatClick = useCallback(() => {
        setChatEnabled(!isChatEnabled);
    }, [isChatEnabled, setChatEnabled]);
    const onExitClick = useCallback(async () => {
        try {
            await room.disconnect();
        } catch (error) {
            console.error('Error disconnecting from room:', error);
        }
        onDisconnect();
    }, [onDisconnect, room]);

    // Layout positioning
    const [containerWidth, setContainerWidth] = useState(
        Dimensions.get('window').width
    );
    const [containerHeight, setContainerHeight] = useState(
        Dimensions.get('window').height
    );
    const agentVisualizationPosition = useAgentVisualizationPosition(
        isChatEnabled,
        isCameraEnabled || isScreenShareEnabled
    );
    const localVideoPosition = useLocalVideoPosition(isChatEnabled, {
        width: containerWidth,
        height: containerHeight,
    });

    let localVideoView = localVideoTrack ? (
        <Animated.View
            style={[
                {
                    position: 'absolute',
                    zIndex: 1,
                    ...localVideoPosition,
                },
            ]}
        >
            <VideoTrack trackRef={localVideoTrack} style={assistantStyles.video} />
        </Animated.View>
    ) : null;

    return (
        <View
            style={assistantStyles.container}
            onLayout={(event) => {
                const { width, height } = event.nativeEvent.layout;
                setContainerWidth(width);
                setContainerHeight(height);
            }}
        >
            <View style={assistantStyles.spacer} />
            <ChatLog
                style={assistantStyles.logContainer}
                transcriptions={transcriptionState.transcriptions}
            />
            <ChatBar
                style={assistantStyles.chatBar}
                value={chatMessage}
                onChangeText={(value) => {
                    setChatMessage(value);
                }}
                onChatSend={onChatSend}
            />

            <Animated.View
                style={[
                    {
                        position: 'absolute',
                        zIndex: 1,
                        backgroundColor: '#000000',
                        ...agentVisualizationPosition,
                    },
                ]}
            >
                <AgentVisualization style={assistantStyles.agentVisualization} />
            </Animated.View>

            {localVideoView}

            <ControlBar
                style={assistantStyles.controlBar}
                options={{
                    isMicEnabled: isMicrophoneEnabled,
                    isCameraEnabled,
                    isScreenShareEnabled,
                    isChatEnabled,
                    onMicClick,
                    onCameraClick,
                    onChatClick,
                    onScreenShareClick,
                    onExitClick,
                }}
            />
        </View>
    );
};

const expandedAgentWidth = 1;
const expandedAgentHeight = 1;
const expandedLocalWidth = 0.3;
const expandedLocalHeight = 0.2;
const collapsedWidth = 0.3;
const collapsedHeight = 0.2;

const createAnimConfig = (toValue: any) => {
    return {
        toValue,
        stiffness: 200,
        damping: 30,
        useNativeDriver: false,
        isInteraction: false,
        overshootClamping: true,
    };
};

const useAgentVisualizationPosition = (
    isChatVisible: boolean,
    hasLocalVideo: boolean
) => {
    const width = useAnimatedValue(
        isChatVisible ? collapsedWidth : expandedAgentWidth
    );
    const height = useAnimatedValue(
        isChatVisible ? collapsedHeight : expandedAgentHeight
    );

    useEffect(() => {
        const widthAnim = Animated.spring(
            width,
            createAnimConfig(isChatVisible ? collapsedWidth : expandedAgentWidth)
        );
        const heightAnim = Animated.spring(
            height,
            createAnimConfig(isChatVisible ? collapsedHeight : expandedAgentHeight)
        );

        widthAnim.start();
        heightAnim.start();

        return () => {
            widthAnim.stop();
            heightAnim.stop();
        };
    }, [width, height, isChatVisible]);

    const x = useAnimatedValue(0);
    const y = useAnimatedValue(0);
    useEffect(() => {
        let targetX: number;
        let targetY: number;

        if (!isChatVisible) {
            targetX = 0;
            targetY = 0;
        } else {
            if (!hasLocalVideo) {
                // Just agent visualizer showing in top section.
                targetX = 0.5 - collapsedWidth / 2;
                targetY = 16;
            } else {
                // Handle agent visualizer showing next to local video.
                targetX = 0.32 - collapsedWidth / 2;
                targetY = 16;
            }
        }

        const xAnim = Animated.spring(x, createAnimConfig(targetX));
        const yAnim = Animated.spring(y, createAnimConfig(targetY));

        xAnim.start();
        yAnim.start();

        return () => {
            xAnim.stop();
            yAnim.stop();
        };
    }, [x, y, isChatVisible, hasLocalVideo]);

    return {
        left: x.interpolate({
            inputRange: [0, 1],
            outputRange: ['0%', '100%'],
        }),
        top: y, // y is defined in pixels
        width: width.interpolate({
            inputRange: [0, 1],
            outputRange: ['0%', '100%'],
        }),
        height: height.interpolate({
            inputRange: [0, 1],
            outputRange: ['0%', '100%'],
        }),
    };
};

const useLocalVideoPosition = (
    isChatVisible: boolean,
    containerDimens: { width: number; height: number }
): ViewStyle => {
    const width = useAnimatedValue(
        isChatVisible ? collapsedWidth : expandedLocalWidth
    );
    const height = useAnimatedValue(
        isChatVisible ? collapsedHeight : expandedLocalHeight
    );

    useEffect(() => {
        const widthAnim = Animated.spring(
            width,
            createAnimConfig(isChatVisible ? collapsedWidth : expandedLocalWidth)
        );
        const heightAnim = Animated.spring(
            height,
            createAnimConfig(isChatVisible ? collapsedHeight : expandedLocalHeight)
        );

        widthAnim.start();
        heightAnim.start();

        return () => {
            widthAnim.stop();
            heightAnim.stop();
        };
    }, [width, height, isChatVisible]);

    const x = useAnimatedValue(0);
    const y = useAnimatedValue(0);
    useEffect(() => {
        let targetX: number;
        let targetY: number;

        if (!isChatVisible) {
            targetX = 1 - expandedLocalWidth - 16 / containerDimens.width;
            targetY = 1 - expandedLocalHeight - 106 / containerDimens.height;
        } else {
            // Handle agent visualizer showing next to local video.
            targetX = 0.66 - collapsedWidth / 2;
            targetY = 0; // marginTop handles this.
        }

        const xAnim = Animated.spring(x, createAnimConfig(targetX));
        const yAnim = Animated.spring(y, createAnimConfig(targetY));
        xAnim.start();
        yAnim.start();
        return () => {
            xAnim.stop();
            yAnim.stop();
        };
    }, [containerDimens.width, containerDimens.height, x, y, isChatVisible]);

    return {
        left: x.interpolate({
            inputRange: [0, 1],
            outputRange: ['0%', '100%'],
        }),
        top: y.interpolate({
            inputRange: [0, 1],
            outputRange: ['0%', '100%'],
        }),
        width: width.interpolate({
            inputRange: [0, 1],
            outputRange: ['0%', '100%'],
        }),
        height: height.interpolate({
            inputRange: [0, 1],
            outputRange: ['0%', '100%'],
        }),
        marginTop: 16,
    };
};

const styles = StyleSheet.create({
    container: {
        flex: 1,
    },
    assistantContainer: {
        flex: 1,
    },
    content: {
        flex: 1,
        alignItems: 'center',
        justifyContent: 'center',
        paddingHorizontal: 20,
    },
    logo: {
        width: 59,
        height: 56,
        marginBottom: 16,
    },
    text: {
        color: '#ffffff',
        marginTop: 16,
    },
    activityIndicator: {
        marginTop: 24,
    },
    cancelButton: {
        marginTop: 24,
        paddingVertical: 12,
        paddingHorizontal: 24,
    },
    cancelButtonText: {
        color: '#666666',
    },
});

const assistantStyles = StyleSheet.create({
    container: {
        width: '100%',
        height: '100%',
        alignItems: 'center',
    },
    spacer: {
        height: '24%',
    },
    logContainer: {
        width: '100%',
        flexGrow: 1,
        flexDirection: 'column',
        marginBottom: 8,
    },
    chatBar: {
        left: 0,
        right: 0,
        marginHorizontal: 16,
        marginBottom: 16,
    },
    controlBar: {
        left: 0,
        right: 0,
        zIndex: 2,
        marginHorizontal: 16,
        marginBottom: 8,
    },
    video: {
        width: '100%',
        height: '100%',
    },
    agentVisualization: {
        width: '100%',
        height: '100%',
    },
});
