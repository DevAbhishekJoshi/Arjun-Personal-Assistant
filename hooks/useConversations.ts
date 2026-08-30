import { useState, useCallback, useEffect } from 'react';
import {
    getConversations,
    ConversationSummary,
} from '@/services/chatApi';

// Default user ID
const DEFAULT_USER_ID = 'mobile_user';

export interface ConversationsState {
    conversations: ConversationSummary[];
    isLoading: boolean;
    error: string | null;
    loadConversations: () => Promise<void>;
    refresh: () => Promise<void>;
}

export default function useConversations(
    userId: string = DEFAULT_USER_ID
): ConversationsState {
    const [conversations, setConversations] = useState<ConversationSummary[]>([]);
    const [isLoading, setIsLoading] = useState(false);
    const [error, setError] = useState<string | null>(null);

    const loadConversations = useCallback(async () => {
        setIsLoading(true);
        setError(null);

        try {
            const response = await getConversations(userId);
            setConversations(response.conversations);
        } catch (err) {
            const errorMessage = err instanceof Error ? err.message : 'Failed to load conversations';
            setError(errorMessage);
            console.error('[useConversations] Error:', errorMessage);
        } finally {
            setIsLoading(false);
        }
    }, [userId]);

    // Load conversations on mount
    useEffect(() => {
        loadConversations();
    }, [loadConversations]);

    const refresh = useCallback(async () => {
        await loadConversations();
    }, [loadConversations]);

    return {
        conversations,
        isLoading,
        error,
        loadConversations,
        refresh,
    };
}
