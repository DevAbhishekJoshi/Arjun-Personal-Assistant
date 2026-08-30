import { useCallback, useEffect, useState } from 'react';
import { WidgetDefinition } from '@/components/widgets/WidgetRegistry';

// API Configuration
const API_HOST = '147.93.105.133';
const API_PORT = '8080';
const API_BASE_URL = `http://${API_HOST}:${API_PORT}`;

// User ID - using the same participant name from connection details 
const USER_ID = 'default_user'; // Update with actual user ID if different

export type LayoutState = {
  widgets: WidgetDefinition[];
  loading: boolean;
  error: string | null;
  refresh: () => void;
};

export default function useLayoutFromAPI(): LayoutState {
  const [widgets, setWidgets] = useState<WidgetDefinition[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  const fetchLayout = useCallback(async () => {
    const url = `${API_BASE_URL}/layout/${USER_ID}`;
    console.log('[useLayoutFromAPI] Fetching layout from:', url);
    setLoading(true);
    setError(null);

    try {
      const response = await fetch(url);

      if (!response.ok) {
        throw new Error(`HTTP error: ${response.status} ${response.statusText}`);
      }

      const data = await response.json();
      console.log('[useLayoutFromAPI] Received layout data:', data);

      if (data.widgets && Array.isArray(data.widgets)) {
        setWidgets(data.widgets);
        setError(null);
      } else {
        throw new Error('Invalid layout format: missing widgets array');
      }
    } catch (err) {
      console.error('[useLayoutFromAPI] Error fetching layout:', err);
      setError(err instanceof Error ? err.message : 'Failed to fetch layout');
    } finally {
      setLoading(false);
    }
  }, []);

  useEffect(() => {
    fetchLayout();
  }, [fetchLayout]);

  return {
    widgets,
    loading,
    error,
    refresh: fetchLayout,
  };
}




