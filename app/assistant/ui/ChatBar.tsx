import {
  Image,
  KeyboardAvoidingView,
  Platform,
  StyleProp,
  StyleSheet,
  TextInput,
  TouchableOpacity,
  View,
  ViewStyle,
} from 'react-native';

type ChatBarProps = {
  style: StyleProp<ViewStyle>;
  value: string;
  onChangeText: (text: string) => void;
  onChatSend: (text: string) => void;
  disabled?: boolean;
  onVoicePress?: () => void;
};

export default function ChatBar({
  style,
  value,
  onChangeText,
  onChatSend,
  disabled = false,
  onVoicePress,
}: ChatBarProps) {
  return (
    <KeyboardAvoidingView
      behavior={Platform.OS === 'ios' ? 'padding' : 'height'}
      style={[style]}
      keyboardVerticalOffset={24}
    >
      <View style={[styles.container, disabled && styles.disabledContainer]}>
        <TextInput
          style={[styles.input]}
          value={value}
          placeholder={disabled ? 'Start agent to chat' : 'Message'}
          placeholderTextColor={'#666666'}
          onChangeText={onChangeText}
          multiline={true}
          editable={!disabled}
        />
        {onVoicePress && (
          <TouchableOpacity
            style={[styles.voiceButton]}
            activeOpacity={0.7}
            onPress={onVoicePress}
          >
            <Image
              source={require('@/assets/images/mic_24dp.png')}
              style={styles.voiceIcon}
            />
          </TouchableOpacity>
        )}
        <TouchableOpacity
          style={[styles.button, disabled && styles.disabledButton]}
          activeOpacity={0.7}
          onPress={() => onChatSend(value)}
          disabled={disabled || !value.trim()}
        >
          <View>
            <Image source={require('@/assets/images/arrow_upward_24dp.png')} />
          </View>
        </TouchableOpacity>
      </View>
    </KeyboardAvoidingView>
  );
}

const styles = StyleSheet.create({
  container: {
    width: '100%',
    flexDirection: 'row',
    backgroundColor: '#131313',
    borderRadius: 24,
    padding: 8,
    alignItems: 'center',
  },
  input: {
    outlineStyle: undefined,
    flex: 1,
    flexShrink: 1,
    maxHeight: 120,
    marginStart: 8,
    marginEnd: 8,
    color: '#FFFFFF',
  },
  voiceButton: {
    width: 32,
    height: 32,
    alignItems: 'center',
    justifyContent: 'center',
    marginEnd: 8,
  },
  voiceIcon: {
    width: 20,
    height: 20,
    tintColor: '#FFFFFF',
  },
  button: {
    width: 32,
    height: 32,
    alignItems: 'center',
    justifyContent: 'center',
    borderRadius: 16,
    backgroundColor: '#666666',
  },
  disabledContainer: {
    opacity: 0.5,
  },
  disabledButton: {
    opacity: 0.3,
  },
});
