import React, { useState, useCallback } from 'react';
import {
    StyleSheet,
    View,
    Text,
    TextInput,
    TouchableOpacity,
    ActivityIndicator,
    KeyboardAvoidingView,
    Platform,
    ScrollView,
    Image,
    Alert,
} from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { useRouter } from 'expo-router';
import { Ionicons } from '@expo/vector-icons';
import { useAuth } from '@/contexts/AuthContext';
import { Colors } from '@/constants/Colors';

export default function LoginScreen() {
    const router = useRouter();
    const { login, biometricLogin, biometricAvailable, biometricEnabled, isLoading } = useAuth();
    const colors = Colors.dark; // Always use dark tokens for Stitch Future Minimalist

    const [email, setEmail] = useState('');
    const [password, setPassword] = useState('');
    const [showPassword, setShowPassword] = useState(false);
    const [error, setError] = useState('');
    const [emailFocused, setEmailFocused] = useState(false);
    const [passwordFocused, setPasswordFocused] = useState(false);

    const handleLogin = useCallback(async () => {
        if (!email.trim() || !password.trim()) {
            setError('Please enter email and password');
            return;
        }

        setError('');
        const result = await login(email, password);

        if (!result.success) {
            setError(result.message || 'Login failed');
        }
    }, [email, password, login]);

    const handleBiometricLogin = useCallback(async () => {
        setError('');
        const result = await biometricLogin();

        if (!result.success) {
            setError(result.message || 'Biometric login failed');
        }
    }, [biometricLogin]);

    const navigateToRegister = useCallback(() => {
        router.push('/(auth)/register' as any);
    }, [router]);

    const showBiometric = biometricAvailable && biometricEnabled;

    return (
        <SafeAreaView style={[styles.container, { backgroundColor: colors.background }]}>
            <KeyboardAvoidingView
                behavior={Platform.OS === 'ios' ? 'padding' : 'height'}
                style={styles.keyboardView}
            >
                <ScrollView
                    contentContainerStyle={styles.scrollContent}
                    keyboardShouldPersistTaps="handled"
                >
                    {/* Header */}
                    <View style={styles.header}>
                        <View style={[styles.logoContainer, { borderColor: colors.border }]}>
                            <Text style={[styles.logoText, { color: colors.text }]}>✦</Text>
                        </View>
                        <Text style={[styles.title, { color: colors.text }]}>Hi, I'm Jess.</Text>
                        <Text style={[styles.subtitle, { color: colors.textMuted }]}>Sign in to continue</Text>
                    </View>

                    {/* Glassmorphic Form Card */}
                    <View style={[styles.formCard, { backgroundColor: colors.surfaceGlass, borderColor: colors.border }]}>
                        {error ? (
                            <View style={[styles.errorContainer, { backgroundColor: colors.errorDim }]}>
                                <Ionicons name="alert-circle" size={16} color="#FF6B6B" />
                                <Text style={styles.errorText}>{error}</Text>
                            </View>
                        ) : null}

                        {/* Email Input */}
                        <View
                            style={[
                                styles.inputContainer,
                                {
                                    backgroundColor: colors.surface,
                                    borderColor: emailFocused ? colors.tertiary : colors.border,
                                }
                            ]}
                        >
                            <Ionicons
                                name="mail-outline"
                                size={18}
                                color={emailFocused ? colors.tertiary : colors.textMuted}
                                style={styles.inputIcon}
                            />
                            <TextInput
                                style={[styles.input, { color: colors.text }]}
                                placeholder="Email"
                                placeholderTextColor={colors.textMuted}
                                value={email}
                                onChangeText={setEmail}
                                onFocus={() => setEmailFocused(true)}
                                onBlur={() => setEmailFocused(false)}
                                keyboardType="email-address"
                                autoCapitalize="none"
                                autoComplete="email"
                                editable={!isLoading}
                            />
                        </View>

                        {/* Password Input */}
                        <View
                            style={[
                                styles.inputContainer,
                                {
                                    backgroundColor: colors.surface,
                                    borderColor: passwordFocused ? colors.tertiary : colors.border,
                                }
                            ]}
                        >
                            <Ionicons
                                name="lock-closed-outline"
                                size={18}
                                color={passwordFocused ? colors.tertiary : colors.textMuted}
                                style={styles.inputIcon}
                            />
                            <TextInput
                                style={[styles.input, { color: colors.text }]}
                                placeholder="Password"
                                placeholderTextColor={colors.textMuted}
                                value={password}
                                onChangeText={setPassword}
                                onFocus={() => setPasswordFocused(true)}
                                onBlur={() => setPasswordFocused(false)}
                                secureTextEntry={!showPassword}
                                autoCapitalize="none"
                                editable={!isLoading}
                            />
                            <TouchableOpacity
                                onPress={() => setShowPassword(!showPassword)}
                                style={styles.passwordToggle}
                                hitSlop={{ top: 10, bottom: 10, left: 10, right: 10 }}
                            >
                                <Ionicons
                                    name={showPassword ? 'eye-off-outline' : 'eye-outline'}
                                    size={18}
                                    color={colors.textMuted}
                                />
                            </TouchableOpacity>
                        </View>

                        {/* Login Button - Pill Shaped */}
                        <TouchableOpacity
                            style={[
                                styles.loginButton,
                                { backgroundColor: colors.secondary },
                                isLoading && styles.buttonDisabled
                            ]}
                            onPress={handleLogin}
                            disabled={isLoading}
                            activeOpacity={0.8}
                        >
                            {isLoading ? (
                                <ActivityIndicator color="#fff" />
                            ) : (
                                <Text style={styles.loginButtonText}>Continue</Text>
                            )}
                        </TouchableOpacity>

                        {/* Biometric trigger */}
                        {showBiometric && (
                            <TouchableOpacity
                                style={styles.biometricButton}
                                onPress={handleBiometricLogin}
                                disabled={isLoading}
                                activeOpacity={0.7}
                            >
                                <View style={[styles.biometricIconWrapper, { borderColor: colors.secondary }]}>
                                    <Ionicons name="finger-print" size={28} color={colors.secondary} />
                                </View>
                                <Text style={[styles.biometricText, { color: colors.secondary }]}>
                                    Use Touch ID / Face ID
                                </Text>
                            </TouchableOpacity>
                        )}
                    </View>

                    {/* Footer */}
                    <View style={styles.footer}>
                        <TouchableOpacity onPress={navigateToRegister} disabled={isLoading}>
                            <Text style={[styles.registerLink, { color: colors.tertiary }]}>New here? Create account</Text>
                        </TouchableOpacity>
                    </View>
                </ScrollView>
            </KeyboardAvoidingView>
        </SafeAreaView>
    );
}

const styles = StyleSheet.create({
    container: {
        flex: 1,
    },
    keyboardView: {
        flex: 1,
    },
    scrollContent: {
        flexGrow: 1,
        justifyContent: 'center',
        paddingHorizontal: 24,
        paddingVertical: 32,
    },
    header: {
        alignItems: 'center',
        marginBottom: 36,
    },
    logoContainer: {
        width: 64,
        height: 64,
        backgroundColor: '#1A1A28',
        borderRadius: 16,
        borderWidth: 1,
        alignItems: 'center',
        justifyContent: 'center',
        marginBottom: 24,
        ...Platform.select({
            ios: {
                shadowColor: '#000',
                shadowOffset: { width: 0, height: 10 },
                shadowOpacity: 0.3,
                shadowRadius: 15,
            },
            android: {
                elevation: 4,
            },
        }),
    },
    logoText: {
        fontSize: 28,
        fontWeight: '300',
    },
    title: {
        fontSize: 26,
        fontWeight: '700',
        marginBottom: 8,
        letterSpacing: -0.01,
    },
    subtitle: {
        fontSize: 14,
        textAlign: 'center',
        lineHeight: 20,
    },
    formCard: {
        width: '100%',
        borderRadius: 24,
        borderWidth: 1,
        padding: 24,
        ...Platform.select({
            ios: {
                shadowColor: '#000',
                shadowOffset: { width: 0, height: 10 },
                shadowOpacity: 0.2,
                shadowRadius: 20,
            },
            android: {
                elevation: 4,
            },
        }),
    },
    errorContainer: {
        flexDirection: 'row',
        alignItems: 'center',
        paddingHorizontal: 12,
        paddingVertical: 10,
        borderRadius: 12,
        marginBottom: 16,
    },
    errorText: {
        color: '#ffb4ab',
        marginLeft: 8,
        fontSize: 13,
        flex: 1,
    },
    inputContainer: {
        flexDirection: 'row',
        alignItems: 'center',
        borderRadius: 16,
        marginBottom: 16,
        paddingHorizontal: 16,
        borderWidth: 1,
        height: 54,
    },
    inputIcon: {
        marginRight: 12,
    },
    input: {
        flex: 1,
        height: '100%',
        fontSize: 15,
    },
    passwordToggle: {
        padding: 4,
    },
    loginButton: {
        height: 52,
        borderRadius: 9999, // Pill shape
        alignItems: 'center',
        justifyContent: 'center',
        marginTop: 8,
        ...Platform.select({
            ios: {
                shadowColor: '#6366f1',
                shadowOffset: { width: 0, height: 4 },
                shadowOpacity: 0.25,
                shadowRadius: 8,
            },
            android: {
                elevation: 2,
            },
        }),
    },
    buttonDisabled: {
        opacity: 0.6,
    },
    loginButtonText: {
        color: '#fff',
        fontSize: 15,
        fontWeight: '600',
        letterSpacing: 0.02,
    },
    biometricButton: {
        alignItems: 'center',
        marginTop: 24,
        paddingVertical: 8,
    },
    biometricIconWrapper: {
        width: 56,
        height: 56,
        borderRadius: 28,
        borderWidth: 1,
        alignItems: 'center',
        justifyContent: 'center',
        marginBottom: 10,
        backgroundColor: 'rgba(99, 102, 241, 0.05)',
    },
    biometricText: {
        fontSize: 13,
        fontWeight: '500',
    },
    footer: {
        flexDirection: 'row',
        justifyContent: 'center',
        marginTop: 28,
    },
    footerText: {
        fontSize: 14,
    },
    registerLink: {
        fontSize: 14,
        fontWeight: '600',
    },
});
