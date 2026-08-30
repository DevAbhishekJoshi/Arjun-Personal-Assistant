import { useState, useEffect, useCallback } from 'react';
import {
  getGoals,
  Goal,
  GoalStatus,
  GoalCategory,
  APIError,
} from '@/services/api';

export type GoalsState = {
  goals: Goal[];
  loading: boolean;
  error: string | null;
  refresh: () => void;
};

export default function useGoals(params?: {
  status?: GoalStatus;
  category?: GoalCategory;
  limit?: number;
}): GoalsState {
  const [goals, setGoals] = useState<Goal[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  const fetchGoals = useCallback(async () => {
    setLoading(true);
    setError(null);

    try {
      const data = await getGoals(params);
      setGoals(data);
    } catch (err) {
      const errorMessage =
        err instanceof APIError
          ? err.detail || err.message
          : 'Failed to fetch goals';
      setError(errorMessage);
      console.error('[useGoals] Error:', err);
    } finally {
      setLoading(false);
    }
  }, [params?.status, params?.category, params?.limit]);

  useEffect(() => {
    fetchGoals();
  }, [fetchGoals]);

  return {
    goals,
    loading,
    error,
    refresh: fetchGoals,
  };
}



