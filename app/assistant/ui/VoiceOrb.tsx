import React, { useEffect } from 'react';
import { useWindowDimensions, View } from 'react-native';
import {
  Canvas,
  Circle,
  Group,
  LinearGradient,
  vec,
  Blur,
  Path,
  Skia,
  useClockValue,
  useComputedValue,
  RadialGradient,
} from '@shopify/react-native-skia';
import {
  useSharedValue,
  useDerivedValue,
  withSpring,
  withTiming,
  withRepeat,
  Easing,
  interpolate,
} from 'react-native-reanimated';

interface VoiceOrbProps {
  audioLevel: number; // Expects 0.0 to 1.0 (LiveKit audioLevel)
  mode?: 'listening' | 'speaking' | 'processing';
}

export const VoiceOrb = ({ audioLevel, mode = 'listening' }: VoiceOrbProps) => {
  const { width } = useWindowDimensions();
  const ORB_SIZE = width * 0.55; // Adjust size relative to screen
  const CENTER = vec(ORB_SIZE / 2, ORB_SIZE / 2);
  const RADIUS = ORB_SIZE / 2;

  // --- ANIMATION VALUES ---
  
  // 1. Smooth Audio Level (Prevents jittery movement)
  const smoothedLevel = useDerivedValue(() => {
    return withSpring(audioLevel, { damping: 15, stiffness: 120 });
  });

  // 2. Continuous Time (For wave movement)
  const clock = useClockValue();

  // 3. Breathing Effect (For idle state)
  const breathe = useSharedValue(0);
  
  useEffect(() => {
    breathe.value = withRepeat(
      withTiming(1, { duration: 2500, easing: Easing.inOut(Easing.quad) }),
      -1,
      true
    );
  }, []);

  // --- WAVEFORM GENERATOR ---
  // Generates a sine wave path based on time and audio level
  const createWave = (offsetAngle: number, speed: number, colorIndex: number) => {
    return useComputedValue(() => {
      const path = Skia.Path.Make();
      const amplitude = interpolate(smoothedLevel.value, [0, 1], [10, 80]); // Wave height
      const frequency = 3; 
      const phase = (clock.current / 1000) * speed + offsetAngle;
      
      // Idle movement (breathing) vs Active movement (audio)
      const idleAmp = interpolate(breathe.value, [0, 1], [5, 12]);
      const currentAmp = Math.max(amplitude, idleAmp);

      path.moveTo(0, RADIUS);

      // Draw sine wave points across the width of the sphere
      for (let x = 0; x <= ORB_SIZE; x += 5) {
        // Normalize x from -1 to 1 for the sphere calculation
        const normalizedX = (x - RADIUS) / RADIUS;
        // Sphere envelope: Tapers the waves at the edges to fit inside the circle
        const envelope = Math.sqrt(1 - normalizedX * normalizedX); 
        
        const y = RADIUS + Math.sin(x * 0.03 * frequency + phase) * currentAmp * envelope;
        path.lineTo(x, y);
      }
      
      return path;
    }, [clock, smoothedLevel, breathe]);
  };

  // Create 3 distinct waves for that "energy" look
  const path1 = createWave(0, 4, 0);
  const path2 = createWave(Math.PI / 2, 5, 1);
  const path3 = createWave(Math.PI, 3, 2);

  // --- DYNAMIC COLORS ---
  // Blue/Cyan for listening, Purple/Pink for speaking
  const primaryColor = mode === 'speaking' ? '#D600FF' : '#00E5FF';
  const secondaryColor = mode === 'speaking' ? '#6B00FF' : '#2D00F7';

  return (
    <View style={{ width: ORB_SIZE, height: ORB_SIZE, alignItems: 'center', justifyContent: 'center' }}>
      <Canvas style={{ width: ORB_SIZE, height: ORB_SIZE }}>
        
        {/* LAYER 1: Outer Glow (Behind everything) */}
        <Group>
          <Blur blur={30} />
          <Circle cx={RADIUS} cy={RADIUS} r={RADIUS * 0.9}>
            <RadialGradient
              c={CENTER}
              r={RADIUS}
              colors={[primaryColor, secondaryColor, 'transparent']}
              positions={[0.4, 0.8, 1]}
            />
          </Circle>
        </Group>

        {/* LAYER 2: The Glass Sphere Container */}
        <Group>
          {/* We clip everything inside this group to the circle shape */}
          <Circle cx={RADIUS} cy={RADIUS} r={RADIUS} clip />
          
          {/* Dark Glass Background */}
          <Circle cx={RADIUS} cy={RADIUS} r={RADIUS} color="rgba(10, 10, 20, 0.6)" />

          {/* THE WAVES */}
          <Group style="stroke" strokeWidth={3} strokeJoin="round" strokeCap="round">
            <Blur blur={1} /> {/* Slight blur for neon effect */}
            
            {/* Wave 1 - Cyan/Bright */}
            <Path path={path1} color={primaryColor} strokeWidth={4} style="stroke" opacity={0.8} />
            
            {/* Wave 2 - Blue/Mid */}
            <Path path={path2} color={secondaryColor} strokeWidth={3} style="stroke" opacity={0.6} />
            
            {/* Wave 3 - White/Highlight */}
            <Path path={path3} color="white" strokeWidth={2} style="stroke" opacity={0.3} />
          </Group>

          {/* Internal Reflection (Top shine) */}
          <Circle cx={RADIUS} cy={RADIUS * 0.5} r={RADIUS * 1.2} opacity={0.15}>
             <LinearGradient
                start={vec(RADIUS, 0)}
                end={vec(RADIUS, RADIUS)}
                colors={['white', 'transparent']}
             />
          </Circle>
        </Group>

        {/* LAYER 3: The Rim (Outer Edge) */}
        <Circle cx={RADIUS} cy={RADIUS} r={RADIUS} style="stroke" strokeWidth={2}>
           <LinearGradient
             start={vec(0, 0)}
             end={vec(ORB_SIZE, ORB_SIZE)}
             colors={[primaryColor, 'transparent', secondaryColor]}
             positions={[0, 0.5, 1]}
           />
        </Circle>

      </Canvas>
    </View>
  );
};


