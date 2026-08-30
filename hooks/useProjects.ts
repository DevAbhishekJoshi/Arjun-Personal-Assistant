import { useState, useEffect, useCallback } from 'react';
import {
  getProjects,
  Project,
  ProjectStatus,
  APIError,
} from '@/services/api';

export type ProjectsState = {
  projects: Project[];
  loading: boolean;
  error: string | null;
  refresh: () => void;
};

export default function useProjects(params?: {
  status?: ProjectStatus;
  limit?: number;
}): ProjectsState {
  const [projects, setProjects] = useState<Project[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  const fetchProjects = useCallback(async () => {
    setLoading(true);
    setError(null);

    try {
      const data = await getProjects(params);
      setProjects(data);
    } catch (err) {
      const errorMessage =
        err instanceof APIError
          ? err.detail || err.message
          : 'Failed to fetch projects';
      setError(errorMessage);
      console.error('[useProjects] Error:', err);
    } finally {
      setLoading(false);
    }
  }, [params?.status, params?.limit]);

  useEffect(() => {
    fetchProjects();
  }, [fetchProjects]);

  return {
    projects,
    loading,
    error,
    refresh: fetchProjects,
  };
}



