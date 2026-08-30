import { useEffect, useState } from 'react';
import { useVoiceAssistant } from '@livekit/components-react';
import { useLocalParticipant, useRoomContext } from '@livekit/components-react';

/**
 * Hook to get audio level from either the agent participant or local participant
 * Returns a value between 0.0 and 1.0
 */
export function useAudioLevel(source: 'agent' | 'local' = 'agent'): number {
  const [audioLevel, setAudioLevel] = useState(0);
  const room = useRoomContext();
  const { agent } = useVoiceAssistant();
  const { localParticipant } = useLocalParticipant();

  useEffect(() => {
    let intervalId: NodeJS.Timeout | null = null;

    const participant = source === 'agent' ? agent : localParticipant;

    if (participant && room) {
      // Poll audio level periodically from participant
      intervalId = setInterval(() => {
        try {
          // Get audio level from participant
          const level = participant.audioLevel ?? 0;
          setAudioLevel(Math.min(Math.max(level, 0), 1)); // Clamp between 0 and 1
        } catch (error) {
          // Fallback to 0 if error
          setAudioLevel(0);
        }
      }, 50); // Update every 50ms for smooth animation
    } else {
      setAudioLevel(0);
    }

    return () => {
      if (intervalId) {
        clearInterval(intervalId);
      }
    };
  }, [participant, source, room, agent, localParticipant]);

  return audioLevel;
}

