# Arjun API Documentation

Complete REST API documentation for the Arjun voice assistant backend.

## Base URL

```
http://localhost:8080
```

Default port: `8080` (configurable via `LAYOUT_API_PORT` environment variable)

## Authentication

All API endpoints require authentication via HTTP headers.

### Header Format

```
Authorization: Bearer <token>
```

**Development Alternative:**
```
X-User-ID: <user_id>
```

For development/testing, you can use the `X-User-ID` header instead of a Bearer token. The API will extract the user_id from either source.

### Example

```javascript
const headers = {
  'Authorization': 'Bearer your-token-here',
  'Content-Type': 'application/json'
};

// Or for development:
const headers = {
  'X-User-ID': 'default_user',
  'Content-Type': 'application/json'
};
```

---

## Common Response Formats

### Success Response
Most endpoints return the requested data directly:

```json
{
  "id": 123,
  "name": "Project Name",
  ...
}
```

### Error Response
```json
{
  "detail": "Error message describing what went wrong"
}
```

### HTTP Status Codes
- `200` - Success
- `201` - Created
- `204` - No Content (for DELETE operations)
- `400` - Bad Request (validation error)
- `404` - Not Found
- `500` - Internal Server Error
- `503` - Service Unavailable (feature not enabled)

---

## Endpoints

### Health Check

#### GET `/health`

Check if the API is running.

**Response:**
```json
{
  "status": "ok"
}
```

---

### Layout

#### GET `/layout/{user_id}`

Get dynamic layout data for the home screen.

**Path Parameters:**
- `user_id` (string) - User identifier

**Response:**
```json
{
  "widgets": [
    {
      "type": "greeting",
      "props": {
        "name": "John",
        "message": "Good morning, John!"
      }
    },
    {
      "type": "taskList",
      "props": {
        "title": "Today's Tasks",
        "items": [...]
      }
    }
  ]
}
```

---

## Projects API

Base path: `/api/projects`

### List Projects

#### GET `/api/projects`

Get all projects for the authenticated user.

**Query Parameters:**
- `status` (optional) - Filter by status: `active`, `paused`, `completed`, `archived`
- `limit` (optional) - Maximum results (default: 50, max: 100)

**Example:**
```bash
GET /api/projects?status=active&limit=10
```

**Response:**
```json
[
  {
    "id": 1,
    "user_id": "default_user",
    "name": "Website Redesign",
    "description": "Complete redesign of company website",
    "status": "active",
    "priority": "high",
    "category": "work",
    "due_date": "2024-12-31T00:00:00Z",
    "created_at": "2024-01-15T10:30:00Z",
    "updated_at": "2024-01-20T14:22:00Z"
  }
]
```

### Get Project

#### GET `/api/projects/{id}`

Get a specific project by ID.

**Path Parameters:**
- `id` (integer) - Project ID

**Response:**
```json
{
  "id": 1,
  "user_id": "default_user",
  "name": "Website Redesign",
  "description": "Complete redesign of company website",
  "status": "active",
  "priority": "high",
  "category": "work",
  "due_date": "2024-12-31T00:00:00Z",
  "created_at": "2024-01-15T10:30:00Z",
  "updated_at": "2024-01-20T14:22:00Z"
}
```

### Create Project

#### POST `/api/projects`

Create a new project.

**Request Body:**
```json
{
  "name": "Website Redesign",
  "description": "Complete redesign of company website",
  "priority": "high",
  "category": "work",
  "due_date": "2024-12-31T00:00:00Z"
}
```

**Fields:**
- `name` (string, required) - Project name (1-255 characters)
- `description` (string, optional) - Project description
- `priority` (string, optional) - `low`, `medium`, or `high`
- `category` (string, optional) - Custom category
- `due_date` (datetime, optional) - Target completion date (ISO 8601)

**Response:** `201 Created`
```json
{
  "id": 1,
  "user_id": "default_user",
  "name": "Website Redesign",
  ...
}
```

### Update Project

#### PUT `/api/projects/{id}`

Update an existing project.

**Request Body:**
```json
{
  "name": "Updated Project Name",
  "status": "paused",
  "priority": "medium"
}
```

All fields are optional. Only provided fields will be updated.

**Response:**
```json
{
  "id": 1,
  "name": "Updated Project Name",
  "status": "paused",
  ...
}
```

### Delete Project

#### DELETE `/api/projects/{id}`

Delete a project permanently.

**Response:** `204 No Content`

---

## Goals API

Base path: `/api/goals`

### List Goals

#### GET `/api/goals`

Get all goals for the authenticated user.

**Query Parameters:**
- `status` (optional) - Filter by status: `active`, `achieved`, `abandoned`
- `category` (optional) - Filter by category: `health`, `career`, `financial`, `personal`, `learning`, `custom`
- `limit` (optional) - Maximum results (default: 50, max: 100)

**Response:**
```json
[
  {
    "id": 1,
    "user_id": "default_user",
    "title": "Learn Spanish",
    "description": "Become conversational in Spanish",
    "category": "learning",
    "status": "active",
    "target_date": "2024-12-31T00:00:00Z",
    "linked_project_id": 5,
    "created_at": "2024-01-15T10:30:00Z",
    "achieved_at": null,
    "milestones": [
      {
        "id": 1,
        "goal_id": 1,
        "title": "Complete Module 1",
        "completed": false,
        "order": 0,
        "linked_task_id": null,
        "completed_at": null,
        "created_at": "2024-01-15T10:35:00Z"
      }
    ],
    "progress": {
      "total": 3,
      "completed": 1,
      "remaining": 2,
      "percentage": 33
    }
  }
]
```

### Get Goal

#### GET `/api/goals/{id}`

Get a specific goal with all milestones and progress.

**Response:**
```json
{
  "id": 1,
  "user_id": "default_user",
  "title": "Learn Spanish",
  "description": "Become conversational in Spanish",
  "category": "learning",
  "status": "active",
  "target_date": "2024-12-31T00:00:00Z",
  "linked_project_id": 5,
  "created_at": "2024-01-15T10:30:00Z",
  "achieved_at": null,
  "milestones": [...],
  "progress": {
    "total": 3,
    "completed": 1,
    "remaining": 2,
    "percentage": 33
  }
}
```

### Create Goal

#### POST `/api/goals`

Create a new goal.

**Request Body:**
```json
{
  "title": "Learn Spanish",
  "description": "Become conversational in Spanish",
  "category": "learning",
  "target_date": "2024-12-31T00:00:00Z",
  "linked_project_id": 5
}
```

**Fields:**
- `title` (string, required) - Goal title (1-255 characters)
- `description` (string, optional) - Goal description
- `category` (string, optional) - `health`, `career`, `financial`, `personal`, `learning`, or `custom`
- `target_date` (datetime, optional) - Target completion date (ISO 8601)
- `linked_project_id` (integer, optional) - Link to a project

**Response:** `201 Created`

### Update Goal

#### PUT `/api/goals/{id}`

Update a goal.

**Request Body:**
```json
{
  "title": "Updated Goal Title",
  "status": "achieved",
  "category": "learning"
}
```

**Response:**

### Delete Goal

#### DELETE `/api/goals/{id}`

Delete a goal (cascades to milestones).

**Response:** `204 No Content`

### Get Goal Progress

#### GET `/api/goals/{id}/progress`

Get progress statistics for a goal.

**Response:**
```json
{
  "total": 3,
  "completed": 1,
  "remaining": 2,
  "percentage": 33
}
```

### Add Milestone

#### POST `/api/goals/{id}/milestones`

Add a milestone to a goal.

**Request Body:**
```json
{
  "title": "Complete Module 1",
  "order": 0,
  "linked_task_id": 123
}
```

**Fields:**
- `title` (string, required) - Milestone title
- `order` (integer, optional) - Display order (auto-assigned if not provided)
- `linked_task_id` (integer, optional) - Link to a task

**Response:** `201 Created`

### Update Milestone

#### PUT `/api/goals/{id}/milestones/{milestone_id}`

Update a milestone.

**Request Body:**
```json
{
  "title": "Updated Milestone Title",
  "completed": true
}
```

**Response:**

### Complete Milestone

#### POST `/api/goals/{id}/milestones/{milestone_id}/complete`

Mark a milestone as completed.

**Response:**
```json
{
  "id": 1,
  "goal_id": 1,
  "title": "Complete Module 1",
  "completed": true,
  "order": 0,
  "completed_at": "2024-01-20T15:30:00Z",
  ...
}
```

---

## Routines API

Base path: `/api/routines`

### List Routines

#### GET `/api/routines`

Get all routines for the authenticated user.

**Query Parameters:**
- `active` (boolean, optional) - Filter by active status
- `limit` (optional) - Maximum results (default: 50, max: 100)

**Response:**
```json
[
  {
    "id": 1,
    "user_id": "default_user",
    "title": "Morning Meditation",
    "description": "10 minutes of meditation",
    "frequency": "daily",
    "frequency_days": null,
    "goal_id": 2,
    "active": true,
    "current_streak": 7,
    "longest_streak": 14,
    "last_completed": "2024-01-20T08:00:00Z",
    "created_at": "2024-01-10T10:30:00Z",
    "updated_at": "2024-01-20T08:00:00Z"
  }
]
```

### Get Routine

#### GET `/api/routines/{id}`

Get a specific routine with streak information.

**Response:**
```json
{
  "id": 1,
  "user_id": "default_user",
  "title": "Morning Meditation",
  "description": "10 minutes of meditation",
  "frequency": "daily",
  "frequency_days": null,
  "goal_id": 2,
  "active": true,
  "current_streak": 7,
  "longest_streak": 14,
  "last_completed": "2024-01-20T08:00:00Z",
  "created_at": "2024-01-10T10:30:00Z",
  "updated_at": "2024-01-20T08:00:00Z"
}
```

### Create Routine

#### POST `/api/routines`

Create a new routine.

**Request Body:**
```json
{
  "title": "Morning Meditation",
  "description": "10 minutes of meditation",
  "frequency": "daily",
  "frequency_days": null,
  "goal_id": 2
}
```

**Fields:**
- `title` (string, required) - Routine name (1-255 characters)
- `description` (string, optional) - Routine description
- `frequency` (string, required) - `daily`, `weekly`, or `custom` (default: `daily`)
- `frequency_days` (array of integers, optional) - For custom frequency: day numbers (0=Sunday, 1=Monday, etc.)
- `goal_id` (integer, optional) - Link to a goal

**Response:** `201 Created`

### Update Routine

#### PUT `/api/routines/{id}`

Update a routine.

**Request Body:**
```json
{
  "title": "Updated Routine Name",
  "active": false,
  "frequency": "weekly"
}
```

**Response:**

### Delete Routine

#### DELETE `/api/routines/{id}`

Delete a routine (cascades to completions).

**Response:** `204 No Content`

### Complete Routine

#### POST `/api/routines/{id}/complete`

Mark a routine as completed and update streak.

**Request Body:**
```json
{
  "notes": "Felt great today!"
}
```

**Fields:**
- `notes` (string, optional) - Optional notes about the completion

**Response:**
```json
{
  "routine_id": 1,
  "completion_id": 45,
  "current_streak": 8,
  "longest_streak": 14,
  "streak_broken": false,
  "previous_streak": 7,
  "message": "Done! 'Morning Meditation' completed. One week streak! You're building a real habit!"
}
```

**Note:** The `message` field contains a motivational message that may celebrate streak milestones.

### Get Completion History

#### GET `/api/routines/{id}/completions`

Get completion history for a routine.

**Query Parameters:**
- `limit` (optional) - Maximum results (default: 30, max: 100)

**Response:**
```json
[
  {
    "id": 45,
    "routine_id": 1,
    "completed_at": "2024-01-20T08:00:00Z",
    "notes": "Felt great today!"
  }
]
```

### Get Weekly Stats

#### GET `/api/routines/weekly-stats`

Get weekly routine completion statistics.

**Response:**
```json
{
  "routines_completed": 5,
  "total_completions": 12
}
```

---

## Tasks API

Base path: `/api/tasks`

### List Tasks

#### GET `/api/tasks`

Get all tasks for the authenticated user.

**Query Parameters:**
- `status` (string, optional) - Filter by status: `pending`, `running`, `completed`, `failed`, `cancelled`
- `limit` (optional) - Maximum results (default: 50, max: 100)

**Response:**
```json
[
  {
    "id": 1,
    "user_id": "default_user",
    "task_type": "reminder",
    "payload": {
      "message": "Call mom"
    },
    "status": "pending",
    "priority": 1,
    "scheduled_for": "2024-01-21T14:00:00Z",
    "created_at": "2024-01-20T10:30:00Z",
    "started_at": null,
    "completed_at": null,
    "result": null,
    "error": null
  }
]
```

### Get Task

#### GET `/api/tasks/{id}`

Get a specific task by ID.

**Response:**
```json
{
  "id": 1,
  "user_id": "default_user",
  "task_type": "reminder",
  "payload": {
    "message": "Call mom"
  },
  "status": "pending",
  "priority": 1,
  "scheduled_for": "2024-01-21T14:00:00Z",
  "created_at": "2024-01-20T10:30:00Z",
  "started_at": null,
  "completed_at": null,
  "result": null,
  "error": null
}
```

### Get Task Statistics

#### GET `/api/tasks/stats`

Get task statistics grouped by status.

**Response:**
```json
{
  "stats": {
    "pending": 5,
    "completed": 12,
    "failed": 1,
    "cancelled": 2
  }
}
```

---

## Calendar API

Base path: `/api/calendar`

### List Events

#### GET `/api/calendar/events`

Get calendar events for the authenticated user.

**Query Parameters:**
- `time_min` (datetime, optional) - Start of date range (ISO 8601, defaults to now)
- `time_max` (datetime, optional) - End of date range (ISO 8601, defaults to 30 days from now)
- `max_results` (integer, optional) - Maximum results (default: 50, max: 100)

**Example:**
```bash
GET /api/calendar/events?time_min=2024-01-20T00:00:00Z&time_max=2024-01-27T23:59:59Z
```

**Response:**
```json
[
  {
    "id": "event123",
    "summary": "Team Meeting",
    "start": {
      "dateTime": "2024-01-21T14:00:00Z"
    },
    "end": {
      "dateTime": "2024-01-21T15:00:00Z"
    },
    "description": "Weekly team sync",
    "location": "Conference Room A"
  }
]
```

### Create Event

#### POST `/api/calendar/events`

Create a new calendar event.

**Request Body:**
```json
{
  "title": "Team Meeting",
  "start_time": "2024-01-21T14:00:00Z",
  "end_time": "2024-01-21T15:00:00Z",
  "description": "Weekly team sync",
  "location": "Conference Room A"
}
```

**Fields:**
- `title` (string, required) - Event title
- `start_time` (datetime, required) - Start time (ISO 8601)
- `end_time` (datetime, optional) - End time (ISO 8601)
- `description` (string, optional) - Event description
- `location` (string, optional) - Event location

**Response:** `201 Created`

---

## Dashboard API

Base path: `/api/dashboard`

### Get Dashboard Overview

#### GET `/api/dashboard/overview`

Get a combined overview of all user data.

**Response:**
```json
{
  "tasks": {
    "stats": {
      "pending": 5,
      "completed": 12
    },
    "pending_count": 5,
    "completed_count": 12
  },
  "goals": {
    "active_count": 3,
    "achieved_count": 1,
    "active_goals": [
      {
        "id": 1,
        "title": "Learn Spanish"
      }
    ]
  },
  "routines": {
    "active_count": 4,
    "weekly_completions": 12,
    "active_routines": [
      {
        "id": 1,
        "title": "Morning Meditation",
        "streak": 7
      }
    ]
  },
  "projects": {
    "active_count": 2,
    "active_projects": [
      {
        "id": 1,
        "name": "Website Redesign"
      }
    ]
  }
}
```

### Get Dashboard Stats

#### GET `/api/dashboard/stats`

Get detailed statistics for all features.

**Response:**
```json
{
  "tasks": {
    "stats": {
      "pending": 5,
      "completed": 12,
      "failed": 1
    }
  },
  "goals": {
    "total": 4,
    "by_status": {
      "active": 3,
      "achieved": 1
    },
    "by_category": {
      "learning": 2,
      "health": 1,
      "career": 1
    }
  },
  "routines": {
    "total": 4,
    "active": 4,
    "weekly_completions": 12,
    "total_streak_days": 28
  },
  "projects": {
    "total": 2,
    "by_status": {
      "active": 2
    }
  }
}
```

---

## JavaScript/TypeScript Examples

### Using Fetch API

```javascript
const API_BASE = 'http://localhost:8080';

// Get all active goals
async function getGoals() {
  const response = await fetch(`${API_BASE}/api/goals?status=active`, {
    headers: {
      'Authorization': 'Bearer your-token',
      'Content-Type': 'application/json'
    }
  });
  
  if (!response.ok) {
    throw new Error(`HTTP error! status: ${response.status}`);
  }
  
  return await response.json();
}

// Create a new goal
async function createGoal(goalData) {
  const response = await fetch(`${API_BASE}/api/goals`, {
    method: 'POST',
    headers: {
      'Authorization': 'Bearer your-token',
      'Content-Type': 'application/json'
    },
    body: JSON.stringify(goalData)
  });
  
  if (!response.ok) {
    const error = await response.json();
    throw new Error(error.detail || 'Failed to create goal');
  }
  
  return await response.json();
}

// Complete a routine
async function completeRoutine(routineId, notes = null) {
  const response = await fetch(`${API_BASE}/api/routines/${routineId}/complete`, {
    method: 'POST',
    headers: {
      'Authorization': 'Bearer your-token',
      'Content-Type': 'application/json'
    },
    body: JSON.stringify({ notes })
  });
  
  return await response.json();
}
```

### Using Axios

```javascript
import axios from 'axios';

const api = axios.create({
  baseURL: 'http://localhost:8080',
  headers: {
    'Authorization': 'Bearer your-token',
    'Content-Type': 'application/json'
  }
});

// Get dashboard overview
const getDashboard = async () => {
  const { data } = await api.get('/api/dashboard/overview');
  return data;
};

// Create a project
const createProject = async (projectData) => {
  const { data } = await api.post('/api/projects', projectData);
  return data;
};

// Complete a routine
const completeRoutine = async (routineId, notes) => {
  const { data } = await api.post(`/api/routines/${routineId}/complete`, { notes });
  return data;
};
```

---

## Error Handling

All endpoints return standard HTTP status codes and error messages.

### Common Errors

**400 Bad Request:**
```json
{
  "detail": "Validation error: name is required"
}
```

**404 Not Found:**
```json
{
  "detail": "Project not found"
}
```

**503 Service Unavailable:**
```json
{
  "detail": "Projects feature not available"
}
```

### Error Handling Example

```javascript
try {
  const response = await fetch(`${API_BASE}/api/goals/999`, {
    headers: {
      'Authorization': 'Bearer your-token'
    }
  });
  
  if (!response.ok) {
    if (response.status === 404) {
      console.error('Goal not found');
    } else if (response.status === 503) {
      console.error('Feature not available');
    } else {
      const error = await response.json();
      console.error('Error:', error.detail);
    }
    return;
  }
  
  const goal = await response.json();
  console.log('Goal:', goal);
} catch (error) {
  console.error('Network error:', error);
}
```

---

## Data Types Reference

### Status Values

**Project Status:**
- `active`
- `paused`
- `completed`
- `archived`

**Goal Status:**
- `active`
- `achieved`
- `abandoned`

**Goal Categories:**
- `health`
- `career`
- `financial`
- `personal`
- `learning`
- `custom`

**Task Status:**
- `pending`
- `running`
- `completed`
- `failed`
- `cancelled`

**Routine Frequency:**
- `daily`
- `weekly`
- `custom`

**Priority:**
- `low`
- `medium`
- `high`

### Date Format

All dates use ISO 8601 format:
```
2024-01-20T14:30:00Z
```

---

## Rate Limiting

Currently, there are no rate limits. However, be mindful of:
- Large limit values (max 100)
- Frequent polling (consider caching)
- Batch operations (use appropriate limits)

---

## Testing

### Using curl

```bash
# Get all goals
curl -X GET "http://localhost:8080/api/goals" \
  -H "Authorization: Bearer your-token" \
  -H "Content-Type: application/json"

# Create a goal
curl -X POST "http://localhost:8080/api/goals" \
  -H "Authorization: Bearer your-token" \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Learn Spanish",
    "category": "learning"
  }'

# Complete a routine
curl -X POST "http://localhost:8080/api/routines/1/complete" \
  -H "Authorization: Bearer your-token" \
  -H "Content-Type: application/json" \
  -d '{
    "notes": "Great session!"
  }'
```

### Using Postman

1. Set base URL: `http://localhost:8080`
2. Add header: `Authorization: Bearer <token>`
3. Add header: `Content-Type: application/json`
4. Import endpoints from the examples above

---

## Interactive API Documentation

FastAPI automatically generates interactive API documentation:

- **Swagger UI:** `http://localhost:8080/docs`
- **ReDoc:** `http://localhost:8080/redoc`

These provide:
- Interactive endpoint testing
- Request/response schemas
- Try-it-out functionality

---

## Support

For issues or questions:
- Check the interactive docs at `/docs`
- Review error messages in responses
- Check server logs for detailed error information

