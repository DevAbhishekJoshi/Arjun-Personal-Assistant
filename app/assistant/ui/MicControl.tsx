import { TrackReference, useLocalParticipant } from '@livekit/components-react';
import { BarVisualizer } from '@livekit/react-native';
import { useEffect, useState } from 'react';
import {
  ViewStyle,
  StyleSheet,
  View,
  Image,
  TouchableOpacity,
  StyleProp,
} from 'react-native';

type MicControlProps = {
  style?: StyleProp<ViewStyle>;
  isMicEnabled: boolean;
  onMicClick: () => void;
  size?: 'small' | 'medium' | 'large';
  showVisualizer?: boolean;
};

export default function MicControl({
  style = {},
  isMicEnabled,
  onMicClick,
  size = 'medium',
  showVisualizer = true,
}: MicControlProps) {
  const { microphoneTrack, localParticipant } = useLocalParticipant();
  const [trackRef, setTrackRef] = useState<TrackReference | undefined>(
    undefined
  );

  useEffect(() => {
    if (microphoneTrack) {
      setTrackRef({
        participant: localParticipant,
        publication: microphoneTrack,
        source: microphoneTrack.source,
      });
    } else {
      setTrackRef(undefined);
    }
  }, [microphoneTrack, localParticipant]);

  const micImage = isMicEnabled
    ? require('@/assets/images/mic_24dp.png')
    : require('@/assets/images/mic_off_24dp.png');

  const sizeStyles = {
    small: { button: 48, icon: 20 },
    medium: { button: 64, icon: 24 },
    large: { button: 80, icon: 32 },
  };

  const currentSize = sizeStyles[size];

  return (
    <TouchableOpacity
      style={[
        style,
        styles.container,
        {
          width: currentSize.button,
          height: currentSize.button,
          borderRadius: currentSize.button / 2,
        },
        isMicEnabled ? styles.enabledButton : styles.disabledButton,
      ]}
      activeOpacity={0.7}
      onPress={onMicClick}
    >
      <Image
        style={[styles.icon, { width: currentSize.icon, height: currentSize.icon }]}
        source={micImage}
      />
      {isMicEnabled && trackRef && showVisualizer && (
        <View style={styles.visualizerContainer}>
          <BarVisualizer
            barCount={3}
            trackRef={trackRef}
            style={styles.micVisualizer}
            options={{
              minHeight: 0.1,
              barColor: '#FFFFFF',
              barWidth: 2,
            }}
          />
        </View>
      )}
    </TouchableOpacity>
  );
}

const styles = StyleSheet.create({
  container: {
    alignItems: 'center',
    justifyContent: 'center',
    backgroundColor: '#131313',
    borderWidth: 2,
    borderColor: '#202020',
  },
  enabledButton: {
    backgroundColor: '#002CF2',
    borderColor: '#002CF2',
  },
  disabledButton: {
    backgroundColor: '#131313',
    borderColor: '#202020',
  },
  icon: {
    tintColor: '#FFFFFF',
  },
  visualizerContainer: {
    position: 'absolute',
    bottom: 4,
    width: 20,
    height: 20,
  },
  micVisualizer: {
    width: 20,
    height: 20,
  },
});

