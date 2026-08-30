import React, { useEffect } from 'react';
import {
    StyleSheet,
    View,
    Text,
    TouchableOpacity,
    Image,
} from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { useAuth } from '@/contexts/AuthContext';

export default function BiometricScreen() {
    const { biometricLogin, user, logout } = useAuth();

    // Automatically prompt for biometric on mount
    useEffect(() => {
        const promptBiometric = async () => {
            await biometricLogin();
        };

        // Small delay to ensure screen is visible
        const timer = setTimeout(promptBiometric, 500);
        return () => clearTimeout(timer);
    }, [biometricLogin]);

    const handleRetry = async () => {
        await biometricLogin();
    };

    const handleLogout = async () => {
        await logout();
    };

    return (
        <SafeAreaView style={styles.container}>
            <View style={styles.content}>
                <Image
                    style={styles.logo}
                    source={require('../../assets/images/start-logo.png')}
                />

                <Text style={styles.greeting}>
                    Welcome back{user?.display_name ? `, ${user.display_name}` : ''}
                </Text>

                <Text style={styles.subtitle}>
                    Authenticate to continue
                </Text>

                <TouchableOpacity
                    style={styles.biometricButton}
                    onPress={handleRetry}
                    activeOpacity={0.7}
                >
                    <Ionicons name="finger-print" size={64} color="#002CF2" />
                </TouchableOpacity>

                <Text style={styles.tapText}>Tap to authenticate</Text>

                <TouchableOpacity
                    style={styles.logoutButton}
                    onPress={handleLogout}
                    activeOpacity={0.7}
                >
                    <Text style={styles.logoutText}>Use different account</Text>
                </TouchableOpacity>
            </View>
        </SafeAreaView>
    );
}

const styles = StyleSheet.create({
    container: {
        flex: 1,
        backgroundColor: '#000000',
    },
    content: {
        flex: 1,
        alignItems: 'center',
        justifyContent: 'center',
        paddingHorizontal: 24,
    },
    logo: {
        width: 80,
        height: 76,
        marginBottom: 32,
    },
    greeting: {
        fontSize: 24,
        fontWeight: '600',
        color: '#fff',
        marginBottom: 8,
        textAlign: 'center',
    },
    subtitle: {
        fontSize: 16,
        color: '#666',
        marginBottom: 48,
    },
    biometricButton: {
        width: 120,
        height: 120,
        borderRadius: 60,
        backgroundColor: 'rgba(0, 44, 242, 0.1)',
        alignItems: 'center',
        justifyContent: 'center',
        marginBottom: 16,
    },
    tapText: {
        fontSize: 14,
        color: '#666',
        marginBottom: 48,
    },
    logoutButton: {
        paddingVertical: 12,
        paddingHorizontal: 24,
    },
    logoutText: {
        fontSize: 14,
        color: '#666',
        textDecorationLine: 'underline',
    },
});
