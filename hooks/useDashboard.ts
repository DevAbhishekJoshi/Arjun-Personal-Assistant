import { useState, useEffect, useCallback } from 'react';
import { getDashboardOverview, DashboardOverview, APIError } from '@/services/api';

export type DashboardState = {
  data: DashboardOverview | null;
  loading: boolean;
  error: string | null;
  refresh: () => void;
};

export default function useDashboard(): DashboardState {
  const [data, setData] = useState<DashboardOverview | null>(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  const fetchDashboard = useCallback(async () => {
    setLoading(true);
    setError(null);

    try {
      const overview = await getDashboardOverview();
      setData(overview);
    } catch (err) {
      const errorMessage =
        err instanceof APIError
          ? err.detail || err.message
          : 'Failed to fetch dashboard data';
      setError(errorMessage);
      console.error('[useDashboard] Error:', err);
    } finally {
      setLoading(false);
    }
  }, []);

  useEffect(() => {
    fetchDashboard();
  }, [fetchDashboard]);

  return {
    data,
    loading,
    error,
    refresh: fetchDashboard,
  };
}



