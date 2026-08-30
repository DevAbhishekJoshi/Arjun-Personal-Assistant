import React from 'react';
import {
  StyleSheet,
  TouchableOpacity,
  Text,
  StyleProp,
  ViewStyle,
  ActivityIndicator,
  View,
} from 'react-native';

type AgentControlsProps = {
  style?: StyleProp<ViewStyle>;
  isAgentActive: boolean;
  isConnecting: boolean;
  onStartAgent: () => void;
  onStopAgent: () => void;
};

export default function AgentControls({
  style,
  isAgentActive,
  isConnecting,
  onStartAgent,
  onStopAgent,
}: AgentControlsProps) {
  return (
    <View style={[style, styles.container]}>
      {!isAgentActive ? (
        <TouchableOpacity
          style={[styles.button, styles.startButton]}
          onPress={onStartAgent}
          disabled={isConnecting}
          activeOpacity={0.7}
        >
          {isConnecting ? (
            <ActivityIndicator size="small" color="#FFFFFF" />
          ) : (
            <Text style={styles.buttonText}>Start Agent</Text>
          )}
        </TouchableOpacity>
      ) : (
        <TouchableOpacity
          style={[styles.button, styles.stopButton]}
          onPress={onStopAgent}
          activeOpacity={0.7}
        >
          <Text style={styles.buttonText}>Stop Agent</Text>
        </TouchableOpacity>
      )}
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    width: '100%',
    alignItems: 'center',
  },
  button: {
    paddingVertical: 16,
    paddingHorizontal: 32,
    borderRadius: 24,
    minWidth: 200,
    alignItems: 'center',
    justifyContent: 'center',
    flexDirection: 'row',
  },
  startButton: {
    backgroundColor: '#002CF2',
  },
  stopButton: {
    backgroundColor: '#FF3B30',
  },
  buttonText: {
    color: '#FFFFFF',
    fontSize: 16,
    fontWeight: '600',
  },
});

