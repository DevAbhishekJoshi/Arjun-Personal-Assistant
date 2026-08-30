import { Transcription } from '@/hooks/useDataStreamTranscriptions';
import { useLocalParticipant } from '@livekit/components-react';
import { useCallback } from 'react';
import {
  ListRenderItemInfo,
  StyleProp,
  StyleSheet,
  Text,
  View,
  ViewStyle,
} from 'react-native';
import Animated, { LinearTransition } from 'react-native-reanimated';
import { Ionicons } from '@expo/vector-icons';
import { Colors } from '@/constants/Colors';

export type ChatLogProps = {
  style: StyleProp<ViewStyle>;
  transcriptions: Transcription[];
  localParticipantIdentity?: string;
};

export default function ChatLog({ 
  style, 
  transcriptions,
  localParticipantIdentity,
}: ChatLogProps) {
  // Try to get identity from hook if not provided
  let identity = localParticipantIdentity;
  try {
    if (!identity) {
      const { localParticipant } = useLocalParticipant();
      identity = localParticipant.identity;
    }
  } catch (error) {
    // Not in LiveKitRoom context, use provided identity or undefined
  }

  const renderItem = useCallback(
    ({ item }: ListRenderItemInfo<Transcription>) => {
      const isLocalUser = identity 
        ? item.identity === identity 
        : false;
      if (isLocalUser) {
        return <UserTranscriptionText text={item.segment.text} />;
      } else {
        return <AgentTranscriptionText text={item.segment.text} />;
      }
    },
    [identity]
  );

  return (
    <Animated.FlatList
      renderItem={renderItem}
      data={transcriptions}
      style={style}
      inverted={true}
      itemLayoutAnimation={LinearTransition}
    />
  );
}

const UserTranscriptionText = (props: { text: string }) => {
  let { text } = props;
  const colors = Colors.dark; // Stitch void dark first

  return (
    text && (
      <View style={styles.userTranscriptionContainer}>
        <View style={[styles.userTranscription, { backgroundColor: colors.surfaceContainer, borderColor: colors.border, borderWidth: 1 }]}>
          <Text style={[styles.userText, { color: colors.text }]}>
            {text}
          </Text>
        </View>
      </View>
    )
  );
};

const AgentTranscriptionText = (props: { text: string }) => {
  let { text } = props;
  const colors = Colors.dark;
  return (
    text && (
      <View style={styles.agentTranscriptionContainer}>
        <Ionicons name="sparkles" size={14} color={colors.primary} style={styles.agentIcon} />
        <View style={[styles.agentCard, { backgroundColor: colors.surface, borderColor: colors.border, borderLeftColor: colors.primary }]}>
          <Text style={[styles.agentText, { color: colors.text }]}>
            {text}
          </Text>
        </View>
      </View>
    )
  );
};

const styles = StyleSheet.create({
  userTranscriptionContainer: {
    width: '100%',
    alignItems: 'flex-end',
    paddingHorizontal: 16,
    marginVertical: 4,
  },
  userTranscription: {
    paddingHorizontal: 16,
    paddingVertical: 10,
    borderRadius: 20,
    maxWidth: '80%',
  },
  userText: {
    fontSize: 15,
    lineHeight: 20,
  },
  agentTranscriptionContainer: {
    flexDirection: 'row',
    alignItems: 'flex-start',
    width: '100%',
    paddingHorizontal: 16,
    marginVertical: 6,
  },
  agentIcon: {
    marginRight: 8,
    marginTop: 12,
  },
  agentCard: {
    flex: 1,
    maxWidth: '85%',
    borderWidth: 1,
    borderLeftWidth: 2,
    borderRadius: 12,
    borderTopLeftRadius: 0,
    padding: 12,
  },
  agentText: {
    fontSize: 15,
    lineHeight: 22,
  },
});
