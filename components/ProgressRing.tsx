import React, { useEffect, useRef } from 'react';
import { StyleSheet, View, Text, Animated } from 'react-native';
import { Colors } from '@/constants/Colors';
import { useColorScheme } from '@/hooks/useColorScheme';

type ProgressRingProps = {
  progress: number; // 0-100
  size?: number;
  strokeWidth?: number;
  showPercentage?: boolean;
  showLabel?: string;
  animated?: boolean;
};

export default function ProgressRing({
  progress,
  size = 60,
  strokeWidth = 6,
  showPercentage = false,
  showLabel,
  animated = true,
}: ProgressRingProps) {
  const colorScheme = useColorScheme();
  const colors = Colors[colorScheme ?? 'light'];
  const animatedProgress = useRef(new Animated.Value(0)).current;

  useEffect(() => {
    if (animated) {
      Animated.timing(animatedProgress, {
        toValue: progress,
        duration: 800,
        useNativeDriver: false,
      }).start();
    } else {
      animatedProgress.setValue(progress);
    }
  }, [progress, animated, animatedProgress]);

  // Color based on progress
  const getColor = () => {
    if (progress >= 70) return '#4CAF50'; // Green
    if (progress >= 40) return '#FFC107'; // Yellow/Orange
    return '#F44336'; // Red
  };

  const progressColor = getColor();
  const trackColor = colorScheme === 'dark' ? '#2A2A2A' : '#E0E0E0';
  const radius = size / 2 - strokeWidth / 2;

  // Calculate scale for progress (0-1)
  const scale = animatedProgress.interpolate({
    inputRange: [0, 100],
    outputRange: [0, 1],
  });

  // For display percentage
  const displayProgress = animated
    ? animatedProgress.interpolate({
        inputRange: [0, 100],
        outputRange: [0, 100],
      })
    : progress;

  return (
    <View style={[styles.container, { width: size, height: size }]}>
      {/* Background circle */}
      <View
        style={[
          styles.backgroundCircle,
          {
            width: size,
            height: size,
            borderRadius: size / 2,
            borderWidth: strokeWidth,
            borderColor: trackColor,
          },
        ]}
      />
      
      {/* Progress indicator - filled circle that scales */}
      <Animated.View
        style={[
          styles.progressCircle,
          {
            width: size - strokeWidth * 2,
            height: size - strokeWidth * 2,
            borderRadius: (size - strokeWidth * 2) / 2,
            backgroundColor: progressColor,
            transform: [{ scale }],
            opacity: animatedProgress.interpolate({
              inputRange: [0, 100],
              outputRange: [0, 0.3],
            }),
          },
        ]}
      />

      {/* Label */}
      <View style={styles.labelContainer}>
        {showPercentage ? (
          <View>
            <Animated.Text style={[styles.percentage, { color: colors.text }]}>
              {animated
                ? displayProgress.interpolate({
                    inputRange: [0, 100],
                    outputRange: ['0', '100'],
                  })
                : Math.round(progress)}
              <Text style={styles.percentSign}>%</Text>
            </Animated.Text>
          </View>
        ) : showLabel ? (
          <Text style={[styles.label, { color: colors.text }]} numberOfLines={1}>
            {showLabel}
          </Text>
        ) : null}
      </View>
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    position: 'relative',
    justifyContent: 'center',
    alignItems: 'center',
  },
  backgroundCircle: {
    position: 'absolute',
  },
  progressCircle: {
    position: 'absolute',
  },
  labelContainer: {
    position: 'absolute',
    justifyContent: 'center',
    alignItems: 'center',
    zIndex: 10,
  },
  percentage: {
    fontSize: 12,
    fontWeight: '600',
  },
  percentSign: {
    fontSize: 10,
  },
  label: {
    fontSize: 10,
    fontWeight: '500',
    textAlign: 'center',
  },
});
