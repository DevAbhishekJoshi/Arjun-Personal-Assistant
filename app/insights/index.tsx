import React, { useCallback, useEffect, useMemo, useRef, useState } from 'react';
import {
    ActivityIndicator,
    SafeAreaView,
    ScrollView,
    StyleSheet,
    Text,
    TouchableOpacity,
    View,
} from 'react-native';
import { useLocalSearchParams, useRouter } from 'expo-router';
import { Ionicons } from '@expo/vector-icons';
import ChatBar from '@/app/assistant/ui/ChatBar';
import ChatLog from '@/app/assistant/ui/ChatLog';
import { Transcription } from '@/hooks/useDataStreamTranscriptions';
import { sendChatMessage, createNewConversation } from '@/services/chatApi';
import { markInsightSeen } from '@/services/insightsApi';

const AREA_LABELS: Record<string, string> = {
    sleep_energy: 'Sleep & Energy',
    work_patterns: 'Work Patterns',
    social_life: 'Social Life',
    mood_stress: 'Mood & Stress',
};

function generateId(): string {
    return 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'.replace(/[xy]/g, (c) => {
        const r = (Math.random() * 16) | 0;
        const v = c === 'x' ? r : (r & 0x3) | 0x8;
        return v.toString(16);
    });
}

interface Message {
    id: string;
    role: 'user' | 'assistant';
    content: string;
    timestamp: number;
}

export default function InsightsScreen() {
    const router = useRouter();
    const params = useLocalSearchParams<{
        insight_id?: string;
        insight_text?: string;
        area?: string;
    }>();

    const userId = 'mobile_user'; // Backend resolves real user from JWT

    const insightId = params.insight_id ? parseInt(params.insight_id, 10) : null;
    const insightText = params.insight_text ?? '';
    const area = params.area ?? '';
    const areaLabel = AREA_LABELS[area] ?? area;

    const [messages, setMessages] = useState<Message[]>([]);
    const [chatInput, setChatInput] = useState('');
    const [isLoading, setIsLoading] = useState(false);
    const [isSeedingDone, setIsSeedingDone] = useState(false);
    const conversationId = useRef<string | null>(null);

    // On mount: mark insight seen + seed the conversation
    useEffect(() => {
        let cancelled = false;

        async function initConversation() {
            try {
                // Mark insight as seen
                if (insightId) {
                    await markInsightSeen(insightId).catch(() => {});
                }

                if (!insightText) {
                    setIsSeedingDone(true);
                    return;
                }

                setIsLoading(true);

                // Create a new conversation
                const conv = await createNewConversation(userId);
                if (cancelled) return;
                conversationId.current = conv.conversation_id;

                // Send a hidden seeding message — we do NOT add it to the messages array
                const seedMsg = `Jasmine, you had an insight about me regarding ${areaLabel}. The insight was: "${insightText}". Please bring it up naturally and be ready to talk about it.`;
                const response = await sendChatMessage(seedMsg, userId, conv.conversation_id);
                if (cancelled) return;

                // Only show Jasmine's response as the first message
                const assistantMsg: Message = {
                    id: generateId(),
                    role: 'assistant',
                    content: response.response,
                    timestamp: Date.now(),
                };
                setMessages([assistantMsg]);
            } catch (err) {
                console.warn('[Insights] Failed to seed conversation:', err);
            } finally {
                if (!cancelled) {
                    setIsLoading(false);
                    setIsSeedingDone(true);
                }
            }
        }

        initConversation();
        return () => { cancelled = true; };
    }, []); // eslint-disable-line react-hooks/exhaustive-deps

    const onSend = useCallback(async (text: string) => {
        if (!text.trim() || isLoading) return;
        setChatInput('');
        setIsLoading(true);

        const userMsg: Message = {
            id: generateId(),
            role: 'user',
            content: text,
            timestamp: Date.now(),
        };
        setMessages(prev => [...prev, userMsg]);

        try {
            const response = await sendChatMessage(text, userId, conversationId.current ?? undefined);
            conversationId.current = response.conversation_id;

            const assistantMsg: Message = {
                id: generateId(),
                role: 'assistant',
                content: response.response,
                timestamp: Date.now(),
            };
            setMessages(prev => [...prev, assistantMsg]);
        } catch (err) {
            const errorMsg: Message = {
                id: generateId(),
                role: 'assistant',
                content: "Sorry, something went wrong. Try again.",
                timestamp: Date.now(),
            };
            setMessages(prev => [...prev, errorMsg]);
        } finally {
            setIsLoading(false);
        }
    }, [isLoading, userId]);

    // Convert messages to Transcription format for ChatLog
    const transcriptions: Transcription[] = useMemo(() => {
        return [...messages].reverse().map((msg) => ({
            identity: msg.role === 'user' ? 'user' : 'assistant',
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
        }));
    }, [messages]);

    return (
        <SafeAreaView style={styles.container}>
            {/* Header */}
            <View style={styles.header}>
                <TouchableOpacity style={styles.backButton} onPress={() => router.back()}>
                    <Ionicons name="chevron-down" size={24} color="#FFFFFF" />
                </TouchableOpacity>
                <Text style={styles.headerTitle}>Jasmine noticed something</Text>
                <View style={styles.headerSpacer} />
            </View>

            {/* Insight card */}
            {insightText ? (
                <View style={styles.insightCard}>
                    {areaLabel ? (
                        <Text style={styles.insightArea}>{areaLabel}</Text>
                    ) : null}
                    <Text style={styles.insightText}>{insightText}</Text>
                </View>
            ) : null}

            {/* Chat */}
            {!isSeedingDone ? (
                <View style={styles.seedingContainer}>
                    <ActivityIndicator size="small" color="#666666" />
                    <Text style={styles.seedingText}>Jasmine is thinking…</Text>
                </View>
            ) : (
                <ChatLog
                    style={styles.chatLog}
                    transcriptions={transcriptions}
                    localParticipantIdentity="user"
                />
            )}

            {isLoading && isSeedingDone && (
                <View style={styles.loadingContainer}>
                    <ActivityIndicator size="small" color="#666666" />
                    <Text style={styles.loadingText}>Thinking…</Text>
                </View>
            )}

            <ChatBar
                style={styles.chatBar}
                value={chatInput}
                onChangeText={setChatInput}
                onChatSend={onSend}
                disabled={isLoading || !isSeedingDone}
            />
        </SafeAreaView>
    );
}

const styles = StyleSheet.create({
    container: {
        flex: 1,
        backgroundColor: '#000000',
    },
    header: {
        flexDirection: 'row',
        alignItems: 'center',
        justifyContent: 'space-between',
        paddingHorizontal: 8,
        paddingVertical: 12,
        borderBottomWidth: 1,
        borderBottomColor: '#1a1a1a',
    },
    backButton: {
        padding: 8,
    },
    headerTitle: {
        fontSize: 18,
        fontWeight: '600',
        color: '#FFFFFF',
    },
    headerSpacer: {
        width: 40,
    },
    insightCard: {
        margin: 16,
        padding: 16,
        borderRadius: 12,
        backgroundColor: '#0d1117',
        borderWidth: 1,
        borderColor: '#1e2a3a',
    },
    insightArea: {
        fontSize: 11,
        fontWeight: '600',
        color: '#4a9eff',
        textTransform: 'uppercase',
        letterSpacing: 1,
        marginBottom: 8,
    },
    insightText: {
        fontSize: 16,
        color: '#e8e8e8',
        lineHeight: 24,
    },
    chatLog: {
        flex: 1,
        width: '100%',
    },
    seedingContainer: {
        flex: 1,
        alignItems: 'center',
        justifyContent: 'center',
        gap: 12,
    },
    seedingText: {
        color: '#666666',
        fontSize: 14,
    },
    loadingContainer: {
        flexDirection: 'row',
        alignItems: 'center',
        paddingHorizontal: 16,
        paddingVertical: 8,
    },
    loadingText: {
        marginLeft: 8,
        color: '#666666',
        fontSize: 14,
    },
    chatBar: {
        marginHorizontal: 16,
        marginBottom: 16,
    },
});
