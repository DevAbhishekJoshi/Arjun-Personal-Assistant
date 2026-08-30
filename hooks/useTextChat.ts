import { useState, useCallback } from 'react';
import {
    sendChatMessage,
    ChatResponse,
    ToolCall,
    createNewConversation,
    getConversationMessages,
} from '@/services/chatApi';

// React Native doesn't have Web crypto API — use a simple UUID generator
function generateId(): string {
    return 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'.replace(/[xy]/g, (c) => {
        const r = (Math.random() * 16) | 0;
        const v = c === 'x' ? r : (r & 0x3) | 0x8;
        return v.toString(16);
    });
}

// ============================================
// TYPES
// ============================================

export interface Message {
    id: string;
    role: 'user' | 'assistant';
    content: string;
    timestamp: number;
    toolCalls?: ToolCall[];
}

export interface TextChatState {
    messages: Message[];
    isLoading: boolean;
    isLoadingHistory: boolean;
    error: string | null;
    conversationId: string | null;
    sendMessage: (text: string) => Promise<ChatResponse | null>;
    clearMessages: () => void;
    clearError: () => void;
    startNewConversation: () => Promise<void>;
    loadConversation: (conversationId: string) => Promise<void>;
}

// ============================================
// HOOK
// ============================================

// Default user ID - could be replaced with actual user authentication
const DEFAULT_USER_ID = 'mobile_user';

export default function useTextChat(userId: string = DEFAULT_USER_ID): TextChatState {
    const [messages, setMessages] = useState<Message[]>([]);
    const [isLoading, setIsLoading] = useState(false);
    const [isLoadingHistory, setIsLoadingHistory] = useState(false);
    const [error, setError] = useState<string | null>(null);
    const [conversationId, setConversationId] = useState<string | null>(null);

    const sendMessage = useCallback(async (text: string): Promise<ChatResponse | null> => {
        if (!text.trim()) return null;

        // Clear any previous error
        setError(null);
        setIsLoading(true);

        // Add user message immediately
        const userMessage: Message = {
            id: generateId(),
            role: 'user',
            content: text,
            timestamp: Date.now(),
        };
        setMessages(prev => [...prev, userMessage]);

        try {
            const response = await sendChatMessage(text, userId, conversationId ?? undefined);

            // Update conversation ID for continuity
            setConversationId(response.conversation_id);

            // Add assistant message
            const assistantMessage: Message = {
                id: generateId(),
                role: 'assistant',
                content: response.response,
                timestamp: Date.now(),
                toolCalls: response.tool_calls,
            };
            setMessages(prev => [...prev, assistantMessage]);

            return response;
        } catch (err) {
            const errorMessage = err instanceof Error ? err.message : 'Failed to send message';
            setError(errorMessage);

            // Add error message as assistant response
            const errorResponse: Message = {
                id: generateId(),
                role: 'assistant',
                content: `Sorry, I couldn't process your request. ${errorMessage}`,
                timestamp: Date.now(),
            };
            setMessages(prev => [...prev, errorResponse]);

            return null;
        } finally {
            setIsLoading(false);
        }
    }, [userId, conversationId]);

    const clearMessages = useCallback(() => {
        setMessages([]);
        setConversationId(null);
        setError(null);
    }, []);

    const clearError = useCallback(() => {
        setError(null);
    }, []);

    const startNewConversation = useCallback(async () => {
        setIsLoading(true);
        setError(null);

        try {
            const response = await createNewConversation(userId);
            setMessages([]);
            setConversationId(response.conversation_id);
            console.log('[useTextChat] Started new conversation:', response.conversation_id);
        } catch (err) {
            const errorMessage = err instanceof Error ? err.message : 'Failed to create conversation';
            setError(errorMessage);
            // Fallback: just clear locally even if API fails
            setMessages([]);
            setConversationId(null);
        } finally {
            setIsLoading(false);
        }
    }, [userId]);

    const loadConversation = useCallback(async (convId: string) => {
        setIsLoadingHistory(true);
        setError(null);

        try {
            const response = await getConversationMessages(convId, userId);

            // Convert API messages to our Message format
            const loadedMessages: Message[] = response.messages.map((msg) => ({
                id: msg.id.toString(),
                role: msg.role,
                content: msg.content,
                timestamp: new Date(msg.timestamp).getTime(),
            }));

            setMessages(loadedMessages);
            setConversationId(convId);
            console.log('[useTextChat] Loaded conversation:', convId, 'with', loadedMessages.length, 'messages');
        } catch (err) {
            const errorMessage = err instanceof Error ? err.message : 'Failed to load conversation';
            setError(errorMessage);
        } finally {
            setIsLoadingHistory(false);
        }
    }, [userId]);

    return {
        messages,
        isLoading,
        isLoadingHistory,
        error,
        conversationId,
        sendMessage,
        clearMessages,
        clearError,
        startNewConversation,
        loadConversation,
    };
}
