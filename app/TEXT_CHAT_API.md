# Text Chat API Documentation

REST API for text-based chat with the Arjun AI assistant. This endpoint bypasses LiveKit, allowing direct text communication without room connections.

## Base URL

```
http://localhost:8080/api
```

---

## Endpoints

### POST `/chat`

Send a text message and receive an AI response.

#### Request

```typescript
interface ChatRequest {
  message: string;       // Required: User's message (min 1 char)
  user_id?: string;      // Optional: User identifier (default: "default_user")
  conversation_id?: string; // Optional: Continue existing conversation
}
```

**Example:**
```json
{
  "message": "Set a reminder for 5 minutes to drink water",
  "user_id": "user_123"
}
```

#### Response

```typescript
interface ChatResponse {
  response: string;      // AI's text response
  conversation_id: string; // Use this to continue the conversation
  tool_calls?: ToolCall[]; // Tools executed (if any)
  created_at: string;    // ISO timestamp
}

interface ToolCall {
  name: string;          // Tool name (e.g., "create_reminder")
  arguments: object;     // Arguments passed
  result?: string;       // Tool execution result
}
```

**Example:**
```json
{
  "response": "Got it. I'll remind you about that in 5 minutes.",
  "conversation_id": "abc123-def456",
  "tool_calls": [
    {
      "name": "create_reminder",
      "arguments": {"message": "drink water", "delay_minutes": 5},
      "result": "Got it. I'll remind you about that in 5 minutes."
    }
  ],
  "created_at": "2025-12-25T12:45:00Z"
}
```

---

### GET `/chat/health`

Health check endpoint.

**Response:**
```json
{"status": "ok", "service": "text_chat"}
```

---

### POST `/conversations/new`

Create a new conversation (ignores any existing history).

**Request:**
```json
{
  "user_id": "test_user"
}
```

**Response:**
```json
{
  "conversation_id": "5",
  "created_at": "2025-12-25T13:22:00Z"
}
```

**Example:**
```bash
curl -X POST 'http://localhost:8080/api/conversations/new' \
  -H 'Content-Type: application/json' \
  -d '{"user_id": "test_user"}'
```

Use the returned `conversation_id` with the `/chat` endpoint to start a fresh conversation.

---

### GET `/conversations`

List all conversations for a user.

**Query Parameters:**
| Parameter | Type | Default | Description |
|-----------|------|---------|-------------|
| `user_id` | string | required | User identifier |
| `limit` | int | 50 | Max conversations to return |
| `offset` | int | 0 | Pagination offset |

**Response:**
```typescript
interface ConversationsResponse {
  conversations: ConversationSummary[];
  total: number;
}

interface ConversationSummary {
  id: string;
  room_name: string | null;
  created_at: string;
  updated_at: string;
  message_count: number;
  last_message: string | null; // Preview (first 100 chars)
}
```

**Example:**
```bash
curl 'http://localhost:8080/api/conversations?user_id=test_user'
```

---

### GET `/conversations/{conversation_id}/messages`

Get all messages from a specific conversation.

**Query Parameters:**
| Parameter | Type | Default | Description |
|-----------|------|---------|-------------|
| `user_id` | string | required | User identifier (for security) |
| `limit` | int | 100 | Max messages to return |
| `offset` | int | 0 | Pagination offset |

**Response:**
```typescript
interface MessagesResponse {
  conversation_id: string;
  messages: MessageDetail[];
  total: number;
}

interface MessageDetail {
  id: number;
  role: 'user' | 'assistant';
  content: string;
  timestamp: string;
}
```

**Example:**
```bash
curl 'http://localhost:8080/api/conversations/4/messages?user_id=test_user'
```

---

## Usage Examples

### JavaScript/TypeScript (fetch)

```typescript
async function sendMessage(message: string, userId: string, conversationId?: string) {
  const response = await fetch('http://localhost:8080/api/chat', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({
      message,
      user_id: userId,
      conversation_id: conversationId
    })
  });
  
  if (!response.ok) throw new Error('Chat request failed');
  return response.json();
}

// Usage
const result = await sendMessage("Hello, what can you do?", "user_123");
console.log(result.response);

// Continue conversation
const followUp = await sendMessage(
  "Create a project called Website Redesign", 
  "user_123", 
  result.conversation_id
);
```

### React Hook Example

```tsx
import { useState, useCallback } from 'react';

interface Message {
  role: 'user' | 'assistant';
  content: string;
}

export function useTextChat(userId: string) {
  const [messages, setMessages] = useState<Message[]>([]);
  const [conversationId, setConversationId] = useState<string | null>(null);
  const [isLoading, setIsLoading] = useState(false);

  const sendMessage = useCallback(async (text: string) => {
    setIsLoading(true);
    setMessages(prev => [...prev, { role: 'user', content: text }]);

    try {
      const res = await fetch('http://localhost:8080/api/chat', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          message: text,
          user_id: userId,
          conversation_id: conversationId
        })
      });

      const data = await res.json();
      setConversationId(data.conversation_id);
      setMessages(prev => [...prev, { role: 'assistant', content: data.response }]);
      return data;
    } finally {
      setIsLoading(false);
    }
  }, [userId, conversationId]);

  return { messages, sendMessage, isLoading, conversationId };
}
```

---

## Available AI Capabilities

The text chat supports all the same tools as the voice agent:

| Category | Features |
|----------|----------|
| **Tasks** | Create reminders, queue emails, schedule API calls |
| **Calendar** | Add/list/update/delete Google Calendar events |
| **Projects** | Create and manage projects |
| **Goals** | Create goals with milestones, track progress |
| **Routines** | Daily/weekly habits with streak tracking |
| **Web Search** | Current events, weather, news, real-time info |

---

## Error Handling

| Status | Description |
|--------|-------------|
| `200` | Success |
| `422` | Validation error (e.g., empty message) |
| `500` | Server error |

**Error Response:**
```json
{
  "detail": "Error message here"
}
```

---

## CORS

If testing from a different origin, ensure CORS is configured on the backend. You may need to add CORS middleware to FastAPI.
