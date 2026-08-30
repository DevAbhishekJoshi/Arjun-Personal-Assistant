import React, { useEffect, useRef } from 'react';
import { StyleSheet, View, StyleProp, ViewStyle } from 'react-native';
import Animated, {
  useAnimatedStyle,
  useSharedValue,
  withRepeat,
  withTiming,
  Easing,
} from 'react-native-reanimated';

type BreathingOrbProps = {
  style?: StyleProp<ViewStyle>;
  size?: number;
  color?: string;
  breathingSpeed?: number; // Duration in milliseconds for one breath cycle
};

export default function BreathingOrb({
  style,
  size = 200,
  color = '#002CF2',
  breathingSpeed = 3000,
}: BreathingOrbProps) {
  const scale = useSharedValue(0.8);
  const opacity = useSharedValue(0.6);

  useEffect(() => {
    // Create breathing animation
    scale.value = withRepeat(
      withTiming(1.2, {
        duration: breathingSpeed,
        easing: Easing.inOut(Easing.ease),
      }),
      -1, // Infinite repeat
      true // Reverse animation
    );

    opacity.value = withRepeat(
      withTiming(1, {
        duration: breathingSpeed,
        easing: Easing.inOut(Easing.ease),
      }),
      -1,
      true
    );
  }, [breathingSpeed]);

  const animatedStyle = useAnimatedStyle(() => {
    return {
      transform: [{ scale: scale.value }],
      opacity: opacity.value,
    };
  });

  return (
    <View style={[style, styles.container]}>
      <Animated.View
        style={[
          styles.orb,
          {
            width: size,
            height: size,
            borderRadius: size / 2,
            backgroundColor: color,
          },
          animatedStyle,
        ]}
      />
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    alignItems: 'center',
    justifyContent: 'center',
  },
  orb: {
    shadowColor: '#002CF2',
    shadowOffset: {
      width: 0,
      height: 0,
    },
    shadowOpacity: 0.5,
    shadowRadius: 20,
    elevation: 10,
  },
});


