import { useState, useEffect, useCallback } from 'react';
import {
  getRoutines,
  completeRoutine,
  Routine,
  RoutineCompletionResponse,
  APIError,
} from '@/services/api';

export type RoutinesState = {
  routines: Routine[];
  loading: boolean;
  error: string | null;
  refresh: () => void;
  completeRoutineById: (id: number, notes?: string) => Promise<RoutineCompletionResponse | null>;
};

export default function useRoutines(params?: {
  active?: boolean;
  limit?: number;
}): RoutinesState {
  const [routines, setRoutines] = useState<Routine[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  const fetchRoutines = useCallback(async () => {
    setLoading(true);
    setError(null);

    try {
      const data = await getRoutines(params);
      setRoutines(data);
    } catch (err) {
      const errorMessage =
        err instanceof APIError
          ? err.detail || err.message
          : 'Failed to fetch routines';
      setError(errorMessage);
      console.error('[useRoutines] Error:', err);
    } finally {
      setLoading(false);
    }
  }, [params?.active, params?.limit]);

  const completeRoutineById = useCallback(
    async (id: number, notes?: string): Promise<RoutineCompletionResponse | null> => {
      try {
        const response = await completeRoutine(id, notes);
        // Refresh routines after completion
        await fetchRoutines();
        return response;
      } catch (err) {
        const errorMessage =
          err instanceof APIError
            ? err.detail || err.message
            : 'Failed to complete routine';
        setError(errorMessage);
        console.error('[useRoutines] Error completing routine:', err);
        return null;
      }
    },
    [fetchRoutines]
  );

  useEffect(() => {
    fetchRoutines();
  }, [fetchRoutines]);

  return {
    routines,
    loading,
    error,
    refresh: fetchRoutines,
    completeRoutineById,
  };
}



