import React from 'react';
import {
    Modal,
    View,
    Text,
    TouchableOpacity,
    FlatList,
    StyleSheet,
    ActivityIndicator,
    Pressable,
} from 'react-native';
import { Ionicons } from '@expo/vector-icons';
import { ConversationSummary } from '@/services/chatApi';

interface ConversationsDrawerProps {
    visible: boolean;
    onClose: () => void;
    conversations: ConversationSummary[];
    isLoading: boolean;
    onSelectConversation: (conversationId: string) => void;
    onRefresh: () => void;
    currentConversationId: string | null;
}

export default function ConversationsDrawer({
    visible,
    onClose,
    conversations,
    isLoading,
    onSelectConversation,
    onRefresh,
    currentConversationId,
}: ConversationsDrawerProps) {

    const formatDate = (dateString: string) => {
        const date = new Date(dateString);
        const now = new Date();
        const diffMs = now.getTime() - date.getTime();
        const diffDays = Math.floor(diffMs / (1000 * 60 * 60 * 24));

        if (diffDays === 0) {
            return 'Today';
        } else if (diffDays === 1) {
            return 'Yesterday';
        } else if (diffDays < 7) {
            return `${diffDays} days ago`;
        } else {
            return date.toLocaleDateString();
        }
    };

    const renderConversation = ({ item }: { item: ConversationSummary }) => {
        const isActive = item.id === currentConversationId;

        return (
            <TouchableOpacity
                style={[styles.conversationItem, isActive && styles.activeConversation]}
                onPress={() => {
                    onSelectConversation(item.id);
                    onClose();
                }}
                activeOpacity={0.7}
            >
                <View style={styles.conversationContent}>
                    <Text
                        style={styles.conversationPreview}
                        numberOfLines={2}
                    >
                        {item.last_message || 'New conversation'}
                    </Text>
                    <View style={styles.conversationMeta}>
                        <Text style={styles.conversationDate}>
                            {formatDate(item.updated_at)}
                        </Text>
                        <Text style={styles.messageCount}>
                            {item.message_count} messages
                        </Text>
                    </View>
                </View>
                {isActive && (
                    <View style={styles.activeIndicator} />
                )}
            </TouchableOpacity>
        );
    };

    const renderEmpty = () => (
        <View style={styles.emptyContainer}>
            <Ionicons name="chatbubbles-outline" size={48} color="#444" />
            <Text style={styles.emptyText}>No conversations yet</Text>
            <Text style={styles.emptySubtext}>Start a new chat to begin</Text>
        </View>
    );

    return (
        <Modal
            visible={visible}
            animationType="slide"
            transparent={true}
            onRequestClose={onClose}
        >
            <View style={styles.overlay}>
                <Pressable style={styles.backdrop} onPress={onClose} />
                <View style={styles.drawer}>
                    <View style={styles.header}>
                        <Text style={styles.headerTitle}>Conversations</Text>
                        <TouchableOpacity
                            onPress={onRefresh}
                            style={styles.refreshButton}
                            disabled={isLoading}
                        >
                            <Ionicons
                                name="refresh"
                                size={20}
                                color={isLoading ? '#444' : '#fff'}
                            />
                        </TouchableOpacity>
                    </View>

                    {isLoading && conversations.length === 0 ? (
                        <View style={styles.loadingContainer}>
                            <ActivityIndicator size="large" color="#666" />
                            <Text style={styles.loadingText}>Loading conversations...</Text>
                        </View>
                    ) : (
                        <FlatList
                            data={conversations}
                            renderItem={renderConversation}
                            keyExtractor={(item) => item.id}
                            contentContainerStyle={styles.listContent}
                            ListEmptyComponent={renderEmpty}
                            showsVerticalScrollIndicator={false}
                        />
                    )}
                </View>
            </View>
        </Modal>
    );
}

const styles = StyleSheet.create({
    overlay: {
        flex: 1,
        flexDirection: 'row',
    },
    backdrop: {
        flex: 1,
        backgroundColor: 'rgba(0, 0, 0, 0.5)',
    },
    drawer: {
        width: '80%',
        maxWidth: 320,
        backgroundColor: '#0a0a0a',
        borderLeftWidth: 1,
        borderLeftColor: '#222',
    },
    header: {
        flexDirection: 'row',
        alignItems: 'center',
        justifyContent: 'space-between',
        paddingHorizontal: 16,
        paddingVertical: 16,
        borderBottomWidth: 1,
        borderBottomColor: '#1a1a1a',
    },
    headerTitle: {
        fontSize: 18,
        fontWeight: '600',
        color: '#fff',
    },
    refreshButton: {
        padding: 8,
    },
    listContent: {
        flexGrow: 1,
    },
    conversationItem: {
        flexDirection: 'row',
        alignItems: 'center',
        paddingHorizontal: 16,
        paddingVertical: 14,
        borderBottomWidth: 1,
        borderBottomColor: '#1a1a1a',
    },
    activeConversation: {
        backgroundColor: '#1a1a1a',
    },
    conversationContent: {
        flex: 1,
    },
    conversationPreview: {
        fontSize: 14,
        color: '#fff',
        marginBottom: 4,
    },
    conversationMeta: {
        flexDirection: 'row',
        alignItems: 'center',
    },
    conversationDate: {
        fontSize: 12,
        color: '#666',
        marginRight: 12,
    },
    messageCount: {
        fontSize: 12,
        color: '#444',
    },
    activeIndicator: {
        width: 8,
        height: 8,
        borderRadius: 4,
        backgroundColor: '#002CF2',
        marginLeft: 8,
    },
    emptyContainer: {
        flex: 1,
        alignItems: 'center',
        justifyContent: 'center',
        paddingVertical: 60,
    },
    emptyText: {
        fontSize: 16,
        color: '#666',
        marginTop: 16,
    },
    emptySubtext: {
        fontSize: 14,
        color: '#444',
        marginTop: 4,
    },
    loadingContainer: {
        flex: 1,
        alignItems: 'center',
        justifyContent: 'center',
    },
    loadingText: {
        marginTop: 12,
        color: '#666',
        fontSize: 14,
    },
});
