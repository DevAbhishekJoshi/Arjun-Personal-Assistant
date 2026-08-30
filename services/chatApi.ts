// ============================================
// CHAT API CONFIGURATION
// ============================================
// For Android emulator, localhost points to 10.0.2.2
// For physical device or production, use your VPS IP
const API_BASE_URL = 'http://147.93.105.133:8080/api';

import { getToken } from './authApi';

// Helper function to get headers with auth token
async function getAuthHeaders(): Promise<HeadersInit> {
    const token = await getToken();
    const headers: HeadersInit = {
        'Content-Type': 'application/json',
    };

    if (token) {
        headers['Authorization'] = `Bearer ${token}`;
    }

    return headers;
}

// ============================================
// TYPES
// ============================================

export interface ChatRequest {
    message: string;
    user_id?: string;
    conversation_id?: string;
}

export interface ToolCall {
    name: string;
    arguments: Record<string, unknown>;
    result?: string;
}

export interface ChatResponse {
    response: string;
    conversation_id: string;
    tool_calls?: ToolCall[];
    created_at: string;
}

export interface ChatError {
    detail: string;
}

export interface HealthResponse {
    status: string;
    service: string;
}

export interface ConversationSummary {
    id: string;
    room_name: string | null;
    created_at: string;
    updated_at: string;
    message_count: number;
    last_message: string | null;
}

export interface ConversationsResponse {
    conversations: ConversationSummary[];
    total: number;
}

export interface MessageDetail {
    id: number;
    role: 'user' | 'assistant';
    content: string;
    timestamp: string;
}

export interface MessagesResponse {
    conversation_id: string;
    messages: MessageDetail[];
    total: number;
}

export interface NewConversationResponse {
    conversation_id: string;
    created_at: string;
}

// ============================================
// API FUNCTIONS
// ============================================

/**
 * Send a message to the AI assistant and get a response.
 */
export async function sendChatMessage(
    message: string,
    userId: string = 'default_user',
    conversationId?: string
): Promise<ChatResponse> {
    const requestUrl = `${API_BASE_URL}/chat`;

    console.log('[ChatAPI] Sending message:', message.substring(0, 50) + '...');
    console.log('[ChatAPI] User ID:', userId);
    console.log('[ChatAPI] Conversation ID:', conversationId || 'new conversation');

    try {
        const headers = await getAuthHeaders();
        const response = await fetch(requestUrl, {
            method: 'POST',
            headers,
            body: JSON.stringify({
                message,
                user_id: userId,
                conversation_id: conversationId,
            } as ChatRequest),
        });

        console.log('[ChatAPI] Response status:', response.status);

        if (!response.ok) {
            const errorData = await response.json().catch(() => ({ detail: 'Unknown error' }));
            console.error('[ChatAPI] Error response:', errorData);
            throw new Error(errorData.detail || `Request failed with status ${response.status}`);
        }

        const data: ChatResponse = await response.json();
        console.log('[ChatAPI] Response received:', data.response.substring(0, 50) + '...');
        console.log('[ChatAPI] Conversation ID:', data.conversation_id);

        if (data.tool_calls && data.tool_calls.length > 0) {
            console.log('[ChatAPI] Tool calls:', data.tool_calls.map(t => t.name).join(', '));
        }

        return data;
    } catch (error) {
        console.error('[ChatAPI] Request failed:', error);
        throw error;
    }
}

/**
 * Check if the chat API is available.
 */
export async function checkChatHealth(): Promise<HealthResponse> {
    const requestUrl = `${API_BASE_URL}/chat/health`;

    console.log('[ChatAPI] Checking health...');

    try {
        const headers = await getAuthHeaders();
        const response = await fetch(requestUrl, { headers });

        if (!response.ok) {
            throw new Error(`Health check failed with status ${response.status}`);
        }

        const data: HealthResponse = await response.json();
        console.log('[ChatAPI] Health check:', data.status);

        return data;
    } catch (error) {
        console.error('[ChatAPI] Health check failed:', error);
        throw error;
    }
}

/**
 * Create a new conversation.
 */
export async function createNewConversation(
    userId: string = 'default_user'
): Promise<NewConversationResponse> {
    const requestUrl = `${API_BASE_URL}/conversations/new`;

    console.log('[ChatAPI] Creating new conversation for user:', userId);

    try {
        const headers = await getAuthHeaders();
        const response = await fetch(requestUrl, {
            method: 'POST',
            headers,
            body: JSON.stringify({ user_id: userId }),
        });

        if (!response.ok) {
            const errorData = await response.json().catch(() => ({ detail: 'Unknown error' }));
            throw new Error(errorData.detail || `Request failed with status ${response.status}`);
        }

        const data: NewConversationResponse = await response.json();
        console.log('[ChatAPI] New conversation created:', data.conversation_id);

        return data;
    } catch (error) {
        console.error('[ChatAPI] Failed to create conversation:', error);
        throw error;
    }
}

/**
 * Get list of conversations for a user.
 */
export async function getConversations(
    userId: string,
    limit: number = 50,
    offset: number = 0
): Promise<ConversationsResponse> {
    const params = new URLSearchParams({
        user_id: userId,
        limit: limit.toString(),
        offset: offset.toString(),
    });
    const requestUrl = `${API_BASE_URL}/conversations?${params}`;

    console.log('[ChatAPI] Fetching conversations for user:', userId);

    try {
        const headers = await getAuthHeaders();
        const response = await fetch(requestUrl, { headers });

        if (!response.ok) {
            const errorData = await response.json().catch(() => ({ detail: 'Unknown error' }));
            throw new Error(errorData.detail || `Request failed with status ${response.status}`);
        }

        const data: ConversationsResponse = await response.json();
        console.log('[ChatAPI] Fetched', data.conversations.length, 'conversations');

        return data;
    } catch (error) {
        console.error('[ChatAPI] Failed to fetch conversations:', error);
        throw error;
    }
}

/**
 * Get messages from a specific conversation.
 */
export async function getConversationMessages(
    conversationId: string,
    userId: string,
    limit: number = 100,
    offset: number = 0
): Promise<MessagesResponse> {
    const params = new URLSearchParams({
        user_id: userId,
        limit: limit.toString(),
        offset: offset.toString(),
    });
    const requestUrl = `${API_BASE_URL}/conversations/${conversationId}/messages?${params}`;

    console.log('[ChatAPI] Fetching messages for conversation:', conversationId);

    try {
        const headers = await getAuthHeaders();
        const response = await fetch(requestUrl, { headers });

        if (!response.ok) {
            const errorData = await response.json().catch(() => ({ detail: 'Unknown error' }));
            throw new Error(errorData.detail || `Request failed with status ${response.status}`);
        }

        const data: MessagesResponse = await response.json();
        console.log('[ChatAPI] Fetched', data.messages.length, 'messages');

        return data;
    } catch (error) {
        console.error('[ChatAPI] Failed to fetch messages:', error);
        throw error;
    }
}

