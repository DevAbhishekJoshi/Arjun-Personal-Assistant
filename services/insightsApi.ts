import { getToken } from './authApi';

const API_BASE_URL = 'http://147.93.105.133:8080/api/insights';

export interface Insight {
    id: number;
    area: string;
    insight_text: string;
    created_at: string;
}

async function getAuthHeaders(): Promise<HeadersInit> {
    const token = await getToken();
    const headers: HeadersInit = { 'Content-Type': 'application/json' };
    if (token) headers['Authorization'] = `Bearer ${token}`;
    return headers;
}

/**
 * Fetch the most recent insight that hasn't been notified yet.
 * Returns null if there is no pending insight.
 */
export async function getPendingInsight(): Promise<Insight | null> {
    const headers = await getAuthHeaders();
    const res = await fetch(`${API_BASE_URL}/pending`, { headers });
    if (!res.ok) throw new Error(`Failed to fetch pending insight: ${res.status}`);
    const data = await res.json();
    return data ?? null;
}

/**
 * Mark an insight as both notified and surfaced (user opened the screen).
 */
export async function markInsightSeen(insightId: number): Promise<void> {
    const headers = await getAuthHeaders();
    await fetch(`${API_BASE_URL}/${insightId}/seen`, { method: 'POST', headers });
}

/**
 * Mark an insight as notified only (notification dispatched, not yet opened).
 */
export async function markInsightNotified(insightId: number): Promise<void> {
    const headers = await getAuthHeaders();
    await fetch(`${API_BASE_URL}/${insightId}/notified`, { method: 'POST', headers });
}
