// API Configuration
const API_BASE_URL = process.env.EXPO_PUBLIC_API_BASE_URL;

if (!API_BASE_URL) {
  throw new Error(
    'Missing EXPO_PUBLIC_API_BASE_URL. Copy .env.example to .env and configure the API base URL.'
  );
}

// Import auth functions
import { getToken } from './authApi';

export type ProjectStatus = 'active' | 'paused' | 'completed' | 'archived';
export type GoalStatus = 'active' | 'achieved' | 'abandoned';
export type GoalCategory = 'health' | 'career' | 'financial' | 'personal' | 'learning' | 'custom';
export type TaskStatus = 'pending' | 'running' | 'completed' | 'failed' | 'cancelled';
export type Priority = 'low' | 'medium' | 'high';
export type RoutineFrequency = 'daily' | 'weekly' | 'custom';

export interface Project {
  id: number;
  user_id: string;
  name: string;
  description?: string;
  status: ProjectStatus;
  priority?: Priority;
  category?: string;
  due_date?: string;
  created_at: string;
  updated_at: string;
}

export interface Milestone {
  id: number;
  goal_id: number;
  title: string;
  completed: boolean;
  order: number;
  linked_task_id?: number;
  completed_at?: string;
  created_at: string;
}

export interface GoalProgress {
  total: number;
  completed: number;
  remaining: number;
  percentage: number;
}

export interface Goal {
  id: number;
  user_id: string;
  title: string;
  description?: string;
  category?: GoalCategory;
  status: GoalStatus;
  target_date?: string;
  linked_project_id?: number;
  created_at: string;
  achieved_at?: string;
  milestones?: Milestone[];
  progress?: GoalProgress;
}

export interface Routine {
  id: number;
  user_id: string;
  title: string;
  description?: string;
  frequency: RoutineFrequency;
  frequency_days?: number[];
  goal_id?: number;
  active: boolean;
  current_streak: number;
  longest_streak: number;
  last_completed?: string;
  created_at: string;
  updated_at: string;
}

export interface Task {
  id: number;
  user_id: string;
  task_type: string;
  payload: Record<string, any>;
  status: TaskStatus;
  priority: number;
  scheduled_for?: string;
  created_at: string;
  started_at?: string;
  completed_at?: string;
  result?: any;
  error?: string;
}

export interface TaskStats {
  pending: number;
  completed: number;
  failed?: number;
  cancelled?: number;
}

export interface DashboardOverview {
  tasks: {
    stats: TaskStats;
    pending_count: number;
    completed_count: number;
  };
  goals: {
    active_count: number;
    achieved_count: number;
    active_goals: Array<{ id: number; title: string }>;
  };
  routines: {
    active_count: number;
    weekly_completions: number;
    active_routines: Array<{ id: number; title: string; streak: number }>;
  };
  projects: {
    active_count: number;
    active_projects: Array<{ id: number; name: string }>;
  };
}

export interface DashboardStats {
  tasks: { stats: TaskStats };
  goals: {
    total: number;
    by_status: Record<GoalStatus, number>;
    by_category: Record<string, number>;
  };
  routines: {
    total: number;
    active: number;
    weekly_completions: number;
    total_streak_days: number;
  };
  projects: {
    total: number;
    by_status: Record<ProjectStatus, number>;
  };
}

export interface RoutineCompletionResponse {
  routine_id: number;
  completion_id: number;
  current_streak: number;
  longest_streak: number;
  streak_broken: boolean;
  previous_streak: number;
  message: string;
}

export class APIError extends Error {
  constructor(message: string, public status: number, public detail?: string) {
    super(message);
    this.name = 'APIError';
  }
}

async function getHeaders(): Promise<HeadersInit> {
  const token = await getToken();
  const headers: HeadersInit = { 'Content-Type': 'application/json' };

  if (token) {
    headers['Authorization'] = `Bearer ${token}`;
  }

  return headers;
}

async function apiFetch<T>(endpoint: string, options: RequestInit = {}): Promise<T> {
  const url = `${API_BASE_URL}${endpoint}`;
  const headers = await getHeaders();

  try {
    const response = await fetch(url, {
      ...options,
      headers: { ...headers, ...options.headers },
    });

    if (!response.ok) {
      let errorDetail = `HTTP ${response.status}`;
      try {
        const errorData = await response.json();
        errorDetail = errorData.detail || errorDetail;
      } catch {
        errorDetail = response.statusText || errorDetail;
      }
      throw new APIError(errorDetail, response.status, errorDetail);
    }

    if (response.status === 204) return {} as T;
    return await response.json();
  } catch (error) {
    if (error instanceof APIError) throw error;
    throw new APIError(error instanceof Error ? error.message : 'Network error', 0);
  }
}

export async function getHealth(): Promise<{ status: string }> {
  return apiFetch('/health');
}

export async function getDashboardOverview(): Promise<DashboardOverview> {
  return apiFetch('/api/dashboard/overview');
}

export async function getDashboardStats(): Promise<DashboardStats> {
  return apiFetch('/api/dashboard/stats');
}

export async function getProjects(params?: { status?: ProjectStatus; limit?: number }): Promise<Project[]> {
  const queryParams = new URLSearchParams();
  if (params?.status) queryParams.append('status', params.status);
  if (params?.limit) queryParams.append('limit', params.limit.toString());
  const query = queryParams.toString();
  return apiFetch(`/api/projects${query ? `?${query}` : ''}`);
}

export async function getProject(id: number): Promise<Project> {
  return apiFetch(`/api/projects/${id}`);
}

export async function createProject(project: { name: string; description?: string; priority?: Priority; category?: string; due_date?: string }): Promise<Project> {
  return apiFetch('/api/projects', { method: 'POST', body: JSON.stringify(project) });
}

export async function updateProject(id: number, updates: Partial<Project>): Promise<Project> {
  return apiFetch(`/api/projects/${id}`, { method: 'PUT', body: JSON.stringify(updates) });
}

export async function deleteProject(id: number): Promise<void> {
  return apiFetch(`/api/projects/${id}`, { method: 'DELETE' });
}

export async function getGoals(params?: { status?: GoalStatus; category?: GoalCategory; limit?: number }): Promise<Goal[]> {
  const queryParams = new URLSearchParams();
  if (params?.status) queryParams.append('status', params.status);
  if (params?.category) queryParams.append('category', params.category);
  if (params?.limit) queryParams.append('limit', params.limit.toString());
  const query = queryParams.toString();
  return apiFetch(`/api/goals${query ? `?${query}` : ''}`);
}

export async function getGoal(id: number): Promise<Goal> { return apiFetch(`/api/goals/${id}`); }

export async function createGoal(goal: { title: string; description?: string; category?: GoalCategory; target_date?: string; linked_project_id?: number }): Promise<Goal> {
  return apiFetch('/api/goals', { method: 'POST', body: JSON.stringify(goal) });
}

export async function updateGoal(id: number, updates: Partial<Goal>): Promise<Goal> {
  return apiFetch(`/api/goals/${id}`, { method: 'PUT', body: JSON.stringify(updates) });
}

export async function deleteGoal(id: number): Promise<void> { return apiFetch(`/api/goals/${id}`, { method: 'DELETE' }); }
export async function getGoalProgress(id: number): Promise<GoalProgress> { return apiFetch(`/api/goals/${id}/progress`); }

export async function addMilestone(goalId: number, milestone: { title: string; order?: number; linked_task_id?: number }): Promise<Milestone> {
  return apiFetch(`/api/goals/${goalId}/milestones`, { method: 'POST', body: JSON.stringify(milestone) });
}

export async function updateMilestone(goalId: number, milestoneId: number, updates: Partial<Milestone>): Promise<Milestone> {
  return apiFetch(`/api/goals/${goalId}/milestones/${milestoneId}`, { method: 'PUT', body: JSON.stringify(updates) });
}

export async function completeMilestone(goalId: number, milestoneId: number): Promise<Milestone> {
  return apiFetch(`/api/goals/${goalId}/milestones/${milestoneId}/complete`, { method: 'POST' });
}

export async function getRoutines(params?: { active?: boolean; limit?: number }): Promise<Routine[]> {
  const queryParams = new URLSearchParams();
  if (params?.active !== undefined) queryParams.append('active', params.active.toString());
  if (params?.limit) queryParams.append('limit', params.limit.toString());
  const query = queryParams.toString();
  return apiFetch(`/api/routines${query ? `?${query}` : ''}`);
}

export async function getRoutine(id: number): Promise<Routine> { return apiFetch(`/api/routines/${id}`); }

export async function createRoutine(routine: { title: string; description?: string; frequency: RoutineFrequency; frequency_days?: number[]; goal_id?: number }): Promise<Routine> {
  return apiFetch('/api/routines', { method: 'POST', body: JSON.stringify(routine) });
}

export async function updateRoutine(id: number, updates: Partial<Routine>): Promise<Routine> {
  return apiFetch(`/api/routines/${id}`, { method: 'PUT', body: JSON.stringify(updates) });
}

export async function deleteRoutine(id: number): Promise<void> { return apiFetch(`/api/routines/${id}`, { method: 'DELETE' }); }

export async function completeRoutine(id: number, notes?: string): Promise<RoutineCompletionResponse> {
  return apiFetch(`/api/routines/${id}/complete`, { method: 'POST', body: JSON.stringify({ notes: notes || null }) });
}

export async function getRoutineCompletions(id: number, limit?: number): Promise<Array<{ id: number; routine_id: number; completed_at: string; notes?: string }>> {
  const queryParams = new URLSearchParams();
  if (limit) queryParams.append('limit', limit.toString());
  const query = queryParams.toString();
  return apiFetch(`/api/routines/${id}/completions${query ? `?${query}` : ''}`);
}

export async function getWeeklyStats(): Promise<{ routines_completed: number; total_completions: number }> {
  return apiFetch('/api/routines/weekly-stats');
}

export async function getTasks(params?: { status?: TaskStatus; limit?: number }): Promise<Task[]> {
  const queryParams = new URLSearchParams();
  if (params?.status) queryParams.append('status', params.status);
  if (params?.limit) queryParams.append('limit', params.limit.toString());
  const query = queryParams.toString();
  return apiFetch(`/api/tasks${query ? `?${query}` : ''}`);
}

export async function getTask(id: number): Promise<Task> { return apiFetch(`/api/tasks/${id}`); }
export async function getTaskStats(): Promise<{ stats: TaskStats }> { return apiFetch('/api/tasks/stats'); }
