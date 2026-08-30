import * as SecureStore from 'expo-secure-store';

const API_BASE_URL = process.env.EXPO_PUBLIC_API_BASE_URL;

if (!API_BASE_URL) {
    throw new Error(
        'Missing EXPO_PUBLIC_API_BASE_URL. Copy .env.example to .env and configure the API base URL.'
    );
}

const TOKEN_KEY = 'auth_token';
const USER_KEY = 'auth_user';
const BIOMETRIC_ENABLED_KEY = 'biometric_enabled';

export interface User {
    id: number;
    email: string;
    display_name: string;
    created_at?: string;
    is_active?: boolean;
}

export interface AuthResponse {
    success: boolean;
    user?: User;
    token?: string;
    message?: string;
}

export interface LoginApiResponse {
    success: boolean;
    message: string;
    token?: string;
    token_type?: string;
    expires_in?: number;
    user?: { id: number; email: string; display_name: string };
}

export interface RegisterApiResponse {
    success: boolean;
    message: string;
    user?: { id: number; email: string; display_name: string; created_at: string };
}

export interface MeApiResponse {
    user: {
        id: number;
        email: string;
        display_name: string;
        created_at: string;
        is_active: boolean;
    };
}

export async function saveToken(token: string): Promise<void> {
    await SecureStore.setItemAsync(TOKEN_KEY, token);
}

export async function getToken(): Promise<string | null> {
    return SecureStore.getItemAsync(TOKEN_KEY);
}

export async function deleteToken(): Promise<void> {
    await SecureStore.deleteItemAsync(TOKEN_KEY);
}

export async function saveUser(user: User): Promise<void> {
    await SecureStore.setItemAsync(USER_KEY, JSON.stringify(user));
}

export async function getUser(): Promise<User | null> {
    const userStr = await SecureStore.getItemAsync(USER_KEY);
    if (!userStr) return null;

    try {
        return JSON.parse(userStr);
    } catch {
        return null;
    }
}

export async function deleteUser(): Promise<void> {
    await SecureStore.deleteItemAsync(USER_KEY);
}

export async function setBiometricEnabled(enabled: boolean): Promise<void> {
    await SecureStore.setItemAsync(BIOMETRIC_ENABLED_KEY, enabled ? 'true' : 'false');
}

export async function isBiometricEnabled(): Promise<boolean> {
    const value = await SecureStore.getItemAsync(BIOMETRIC_ENABLED_KEY);
    return value === 'true';
}

export async function loginUser(email: string, password: string): Promise<AuthResponse> {
    const requestUrl = `${API_BASE_URL}/auth/login`;

    try {
        const response = await fetch(requestUrl, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ email, password }),
        });

        const data: LoginApiResponse = await response.json();

        if (data.success && data.token && data.user) {
            const user: User = {
                id: data.user.id,
                email: data.user.email,
                display_name: data.user.display_name,
            };

            await saveToken(data.token);
            await saveUser(user);

            return { success: true, user, token: data.token, message: data.message };
        }

        return { success: false, message: data.message || 'Login failed' };
    } catch (error) {
        return {
            success: false,
            message: error instanceof Error ? error.message : 'Network error. Please try again.',
        };
    }
}

export async function registerUser(
    displayName: string,
    email: string,
    password: string
): Promise<AuthResponse> {
    const requestUrl = `${API_BASE_URL}/auth/register`;

    try {
        const response = await fetch(requestUrl, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ email, password, display_name: displayName }),
        });

        const data: RegisterApiResponse = await response.json();

        if (!response.ok) {
            return { success: false, message: data.message || 'Registration failed' };
        }

        if (data.success && data.user) {
            return loginUser(email, password);
        }

        return { success: false, message: data.message || 'Registration failed' };
    } catch (error) {
        return {
            success: false,
            message: error instanceof Error ? error.message : 'Network error. Please try again.',
        };
    }
}

export async function getCurrentUser(): Promise<AuthResponse> {
    const token = await getToken();
    if (!token) return { success: false, message: 'No token found' };

    const requestUrl = `${API_BASE_URL}/auth/me`;

    try {
        const response = await fetch(requestUrl, {
            method: 'GET',
            headers: {
                Authorization: `Bearer ${token}`,
                'Content-Type': 'application/json',
            },
        });

        if (!response.ok) {
            await deleteToken();
            await deleteUser();
            return { success: false, message: 'Session expired' };
        }

        const data: MeApiResponse = await response.json();
        const user: User = {
            id: data.user.id,
            email: data.user.email,
            display_name: data.user.display_name,
            created_at: data.user.created_at,
            is_active: data.user.is_active,
        };

        await saveUser(user);
        return { success: true, user, token };
    } catch (error) {
        return {
            success: false,
            message: error instanceof Error ? error.message : 'Network error',
        };
    }
}

export async function logoutUser(): Promise<void> {
    await deleteToken();
    await deleteUser();
}

export async function checkAuthStatus(): Promise<AuthResponse> {
    const token = await getToken();
    const storedUser = await getUser();

    if (!token || !storedUser) return { success: false };

    const response = await getCurrentUser();
    if (response.success) return response;

    // Preserve the existing offline-session behavior for network failures.
    if (response.message === 'Network error') {
        return { success: true, user: storedUser, token };
    }

    return response;
}
