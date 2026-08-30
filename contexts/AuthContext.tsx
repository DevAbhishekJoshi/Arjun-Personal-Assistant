import React, { createContext, useContext, useState, useEffect, useCallback } from 'react';
import * as LocalAuthentication from 'expo-local-authentication';
import {
    User,
    loginUser,
    registerUser,
    logoutUser,
    checkAuthStatus,
    isBiometricEnabled,
    setBiometricEnabled,
    getUser,
} from '@/services/authApi';

// ============================================
// TYPES
// ============================================

interface AuthContextType {
    isAuthenticated: boolean;
    isLoading: boolean;
    requiresBiometric: boolean;
    user: User | null;
    biometricAvailable: boolean;
    biometricEnabled: boolean;
    login: (email: string, password: string) => Promise<{ success: boolean; message?: string }>;
    register: (name: string, email: string, password: string) => Promise<{ success: boolean; message?: string }>;
    logout: () => Promise<void>;
    biometricLogin: () => Promise<{ success: boolean; message?: string }>;
    enableBiometric: (enabled: boolean) => Promise<void>;
}

const AuthContext = createContext<AuthContextType | undefined>(undefined);

// ============================================
// PROVIDER
// ============================================

export function AuthProvider({ children }: { children: React.ReactNode }) {
    const [isAuthenticated, setIsAuthenticated] = useState(false);
    const [isLoading, setIsLoading] = useState(true);
    const [requiresBiometric, setRequiresBiometric] = useState(false);
    const [user, setUser] = useState<User | null>(null);
    const [biometricAvailable, setBiometricAvailable] = useState(false);
    const [biometricEnabledState, setBiometricEnabledState] = useState(false);

    // Check biometric availability and auth status on mount
    useEffect(() => {
        const initialize = async () => {
            try {
                // Check biometric availability
                const compatible = await LocalAuthentication.hasHardwareAsync();
                const enrolled = await LocalAuthentication.isEnrolledAsync();
                const hasBiometric = compatible && enrolled;
                setBiometricAvailable(hasBiometric);

                // Check if biometric is enabled for this app
                const bioEnabled = await isBiometricEnabled();
                setBiometricEnabledState(bioEnabled);

                // Check existing auth status
                const authStatus = await checkAuthStatus();
                if (authStatus.success && authStatus.user) {
                    setUser(authStatus.user);

                    // If biometric is available, require it on every app open
                    if (hasBiometric) {
                        setRequiresBiometric(true);
                        // Don't set authenticated yet - wait for biometric
                    } else {
                        // No biometric available, authenticate directly
                        setIsAuthenticated(true);
                    }
                }
            } catch (error) {
                console.error('[AuthContext] Initialization error:', error);
            } finally {
                setIsLoading(false);
            }
        };

        initialize();
    }, []);

    const login = useCallback(async (email: string, password: string) => {
        setIsLoading(true);
        try {
            const response = await loginUser(email, password);
            if (response.success && response.user) {
                setUser(response.user);
                setIsAuthenticated(true);
                return { success: true };
            }
            return { success: false, message: response.message || 'Login failed' };
        } catch (error) {
            return { success: false, message: 'An error occurred' };
        } finally {
            setIsLoading(false);
        }
    }, []);

    const register = useCallback(async (name: string, email: string, password: string) => {
        setIsLoading(true);
        try {
            const response = await registerUser(name, email, password);
            if (response.success && response.user) {
                setUser(response.user);
                setIsAuthenticated(true);
                return { success: true };
            }
            return { success: false, message: response.message || 'Registration failed' };
        } catch (error) {
            return { success: false, message: 'An error occurred' };
        } finally {
            setIsLoading(false);
        }
    }, []);

    const logout = useCallback(async () => {
        setIsLoading(true);
        try {
            await logoutUser();
            setUser(null);
            setIsAuthenticated(false);
        } finally {
            setIsLoading(false);
        }
    }, []);

    const biometricLogin = useCallback(async () => {
        if (!biometricAvailable) {
            return { success: false, message: 'Biometric not available' };
        }

        try {
            const result = await LocalAuthentication.authenticateAsync({
                promptMessage: 'Authenticate with fingerprint',
                fallbackLabel: 'Use password',
                cancelLabel: 'Cancel',
            });

            if (result.success) {
                // Validate token with server to ensure it hasn't expired
                const authStatus = await checkAuthStatus();

                if (authStatus.success && authStatus.user) {
                    setUser(authStatus.user);
                    setRequiresBiometric(false);
                    setIsAuthenticated(true);
                    return { success: true };
                }

                // Token expired or invalid - clear session and force re-login
                await logoutUser();
                setRequiresBiometric(false);
                return { success: false, message: 'Session expired. Please login again.' };
            }

            return { success: false, message: 'Authentication cancelled' };
        } catch (error) {
            console.error('[AuthContext] Biometric login error:', error);
            return { success: false, message: 'Biometric authentication failed' };
        }
    }, [biometricAvailable]);

    const enableBiometric = useCallback(async (enabled: boolean) => {
        await setBiometricEnabled(enabled);
        setBiometricEnabledState(enabled);
    }, []);

    return (
        <AuthContext.Provider
            value={{
                isAuthenticated,
                isLoading,
                requiresBiometric,
                user,
                biometricAvailable,
                biometricEnabled: biometricEnabledState,
                login,
                register,
                logout,
                biometricLogin,
                enableBiometric,
            }}
        >
            {children}
        </AuthContext.Provider>
    );
}

// ============================================
// HOOK
// ============================================

export function useAuth() {
    const context = useContext(AuthContext);
    if (context === undefined) {
        throw new Error('useAuth must be used within an AuthProvider');
    }
    return context;
}
