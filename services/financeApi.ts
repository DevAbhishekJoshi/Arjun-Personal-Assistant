import { getToken } from './authApi';

const API_BASE_URL = 'http://147.93.105.133:8080/api/finance';

async function getAuthHeaders(): Promise<HeadersInit> {
    const token = await getToken();
    const headers: HeadersInit = { 'Content-Type': 'application/json' };
    if (token) headers['Authorization'] = `Bearer ${token}`;
    return headers;
}

// ==================== Types ====================

export interface SmsMessage {
    body: string;
    date: string; // ISO-8601
}

export interface ParseSmsResponse {
    saved: number;
    skipped: number;
}

export interface Transaction {
    id: string;
    user_id: string;
    amount: number;
    type: 'debit' | 'credit';
    merchant?: string;
    category: string;
    bank?: string;
    transaction_date: string;
    raw_sms: string;
    notes?: string;
    manually_edited?: boolean;
    created_at: string;
}

export interface TransactionPatch {
    category?: string;
    merchant?: string;
    notes?: string;
}

export interface TransactionsResponse {
    transactions: Transaction[];
    total: number;
}

export interface CategoryBreakdown {
    category: string;
    total: number;
    count: number;
}

export interface TopMerchant {
    merchant: string;
    total: number;
    count: number;
}

export interface SpendingSummary {
    period_days: number;
    total_spent: number;
    total_credited: number;
    by_category: CategoryBreakdown[];
    top_merchants: TopMerchant[];
    transaction_count: number;
}

export interface TransactionQueryParams {
    days?: number;
    category?: string;
    type?: 'debit' | 'credit';
    limit?: number;
    offset?: number;
}

export interface BudgetResponse {
    category: string;
    monthly_limit: number;
    spent_this_month: number;
    percent_used: number;
}

export interface BudgetsResponse {
    budgets: BudgetResponse[];
}

// ==================== API functions ====================

/**
 * Send bank SMS messages to the backend for Gemini parsing and storage.
 */
export async function parseSmsMessages(messages: SmsMessage[]): Promise<ParseSmsResponse> {
    const headers = await getAuthHeaders();
    const controller = new AbortController();
    const timeout = setTimeout(() => controller.abort(), 45_000); // 45 s per batch
    try {
        const response = await fetch(`${API_BASE_URL}/parse-sms`, {
            method: 'POST',
            headers,
            body: JSON.stringify({ messages }),
            signal: controller.signal,
        });
        if (!response.ok) {
            const err = await response.json().catch(() => ({ detail: 'Unknown error' }));
            throw new Error(err.detail || `HTTP ${response.status}`);
        }
        return response.json();
    } finally {
        clearTimeout(timeout);
    }
}

/**
 * Fetch transactions for the current user with optional filters.
 */
export async function getTransactions(
    params: TransactionQueryParams = {}
): Promise<TransactionsResponse> {
    const query = new URLSearchParams();
    if (params.days != null) query.append('days', String(params.days));
    if (params.category) query.append('category', params.category);
    if (params.type) query.append('type', params.type);
    if (params.limit != null) query.append('limit', String(params.limit));
    if (params.offset != null) query.append('offset', String(params.offset));

    const headers = await getAuthHeaders();
    const url = `${API_BASE_URL}/transactions${query.toString() ? `?${query}` : ''}`;
    const response = await fetch(url, { headers });

    if (!response.ok) {
        const err = await response.json().catch(() => ({ detail: 'Unknown error' }));
        throw new Error(err.detail || `HTTP ${response.status}`);
    }

    return response.json();
}

/**
 * Fetch a spending summary for the given number of days (default 30).
 */
export async function patchTransaction(id: string, patch: TransactionPatch): Promise<Transaction> {
    const headers = await getAuthHeaders();
    const response = await fetch(`${API_BASE_URL}/transactions/${id}`, {
        method: 'PATCH',
        headers,
        body: JSON.stringify(patch),
    });
    if (!response.ok) {
        const err = await response.json().catch(() => ({ detail: 'Unknown error' }));
        throw new Error(err.detail || `HTTP ${response.status}`);
    }
    return response.json();
}

export async function getBudgets(): Promise<BudgetsResponse> {
    const headers = await getAuthHeaders();
    const response = await fetch(`${API_BASE_URL}/budgets`, { headers });
    if (!response.ok) {
        const err = await response.json().catch(() => ({ detail: 'Unknown error' }));
        throw new Error(err.detail || `HTTP ${response.status}`);
    }
    return response.json();
}

export async function upsertBudget(category: string, monthly_limit: number): Promise<BudgetResponse> {
    const headers = await getAuthHeaders();
    const response = await fetch(`${API_BASE_URL}/budgets/${category}`, {
        method: 'PUT',
        headers,
        body: JSON.stringify({ category, monthly_limit }),
    });
    if (!response.ok) {
        const err = await response.json().catch(() => ({ detail: 'Unknown error' }));
        throw new Error(err.detail || `HTTP ${response.status}`);
    }
    return response.json();
}

export async function deleteBudget(category: string): Promise<void> {
    const headers = await getAuthHeaders();
    await fetch(`${API_BASE_URL}/budgets/${category}`, { method: 'DELETE', headers });
}

export async function getSpendingSummary(days = 30): Promise<SpendingSummary> {
    const headers = await getAuthHeaders();
    const response = await fetch(`${API_BASE_URL}/summary?days=${days}`, { headers });

    if (!response.ok) {
        const err = await response.json().catch(() => ({ detail: 'Unknown error' }));
        throw new Error(err.detail || `HTTP ${response.status}`);
    }

    return response.json();
}
