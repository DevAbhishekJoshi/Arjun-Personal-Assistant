# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

---

## Project Overview

**Arjun** is a voice + text AI assistant. It consists of two repositories:

- **Frontend** (`d:\arjun-repo\Arjun`): React Native / Expo mobile app (this repo)
- **Backend** (`d:\arjun-repo\arjun-backend\arjun-backend`): Python LiveKit Agents voice AI service

---

## Frontend Commands

```bash
# Install dependencies
npm install

# Start Metro bundler
npm start

# Run on Android (requires connected device or emulator)
npm run android

# Run on iOS
npm run ios

# Type check (no emit)
npm run typescript

# Lint
npm run lint

# Run tests (watch mode)
npm test

# Run tests (CI, no watch)
npm run ci:test
```

> The app uses `expo-dev-client` and **cannot run on Expo Go** — a native build is required.

---

## Backend Commands

All backend commands run from `d:\arjun-repo\arjun-backend\arjun-backend`. The backend uses `uv` as the package manager.

```bash
# Install dependencies
uv sync

# Download required model files (first-time setup)
uv run src/agent.py download-files

# Run agent in dev mode (hot reload)
uv run src/agent.py dev

# Run agent in console (terminal testing without LiveKit room)
uv run src/agent.py console

# Run tests
uv run pytest

# Format code
uv run ruff format

# Lint code
uv run ruff check
```

**Required `.env.local` variables:**
```
LIVEKIT_URL=
LIVEKIT_API_KEY=
LIVEKIT_API_SECRET=
ASSEMBLYAI_API_KEY=
GOOGLE_API_KEY=
ELEVENLABS_API_KEY=
TAVILY_API_KEY=        # optional – web search
```

**Optional feature flags (default true):**
```
SEMANTIC_SEARCH_ENABLED=true
KNOWLEDGE_EXTRACTION_ENABLED=true
LOG_TOKEN_USAGE=false
```

---

## Frontend Architecture

### Navigation (expo-router)

File-based routing. Two protected route groups:

- `app/(auth)/` — Login, Register, Biometric screens. Redirected here when not authenticated.
- `app/(tabs)/` — Main app: Home (dashboard), Projects, Goals, Chat, Settings tabs.
- `app/assistant/` — Voice assistant UI. Entered on-demand; not a tab. Manages the LiveKit room lifecycle.

Navigation guard lives in [app/_layout.tsx](app/_layout.tsx) inside `RootLayoutNav`. It reads `AuthContext` and redirects between `(auth)` and `(tabs)` depending on auth state, handling biometric re-authentication on every app open.

### Auth Flow

[contexts/AuthContext.tsx](contexts/AuthContext.tsx) is the global auth state provider wrapping the entire app. It uses [services/authApi.ts](services/authApi.ts) for API calls and `expo-secure-store` for persisting the JWT and user object locally.

On startup:
1. Check if biometric hardware is enrolled.
2. Validate the stored JWT with `/api/auth/me`.
3. If a valid token exists and biometrics are available → go to biometric screen.
4. Otherwise → set authenticated or redirect to login.

### Service Layer

| File | Purpose |
|---|---|
| [services/authApi.ts](services/authApi.ts) | Auth API calls + SecureStore for JWT persistence |
| [services/api.ts](services/api.ts) | All data APIs (projects, goals, routines, tasks, dashboard) |
| [services/chatApi.ts](services/chatApi.ts) | Text chat + conversation history endpoints |

All data APIs use `apiFetch` in [services/api.ts](services/api.ts) which automatically injects the Bearer token from SecureStore.

**Base URL:** `http://147.93.105.133:8080` (hardcoded in multiple files; update via `EXPO_PUBLIC_API_HOST` / `EXPO_PUBLIC_API_PORT` env vars in `services/api.ts`, but `authApi.ts` and `chatApi.ts` have it hardcoded).

### Voice (LiveKit)

[hooks/useConnectionDetails.ts](hooks/useConnectionDetails.ts) fetches a LiveKit room token from the token server (`http://147.93.105.133:3001/getToken`). [app/assistant/index.tsx](app/assistant/index.tsx) manages the `<LiveKitRoom>` lifecycle — the room is only created when the user explicitly starts the agent.

The participant's `identity` (set from the user's auth identity) is sent to the backend and used as `user_id` for all per-user data.

### Dashboard / Dynamic Layout

[hooks/useLayoutFromAPI.ts](hooks/useLayoutFromAPI.ts) fetches a widget layout from `GET /layout/{user_id}`. The backend generates this layout dynamically based on the user's data. Widgets are rendered by `components/widgets/`.

### Hooks

| Hook | What it manages |
|---|---|
| `useConnectionDetails` | LiveKit token + server URL |
| `useTextChat` | Text chat message state + API calls |
| `useLayoutFromAPI` | Dynamic dashboard widget layout |
| `useDashboard`, `useGoals`, `useProjects`, `useRoutines` | CRUD state for each domain |

---

## Backend Architecture

### Entry Point

`src/agent.py` is the only entrypoint. On startup it:
1. Starts the FastAPI layout/HTTP server in a background thread.
2. Preloads the Silero VAD model in the worker process (`prewarm`).
3. Registers `@server.rtc_session()` handler `my_agent` which runs for each LiveKit room session.

### AI Pipeline (per voice session)

```
User voice → AssemblyAI STT → Gemini 3 Flash LLM → ElevenLabs TTS → User voice
```

VAD uses Silero. Noise cancellation uses BVC (or BVCTelephony for SIP participants).

### Memory & Context

Each voice session builds conversation context from Supabase via the **ContextBuilder** (`context_builder.py`), which is shared with the text chat API. Context injection flow per user message:

1. Generate local embedding via `sentence-transformers` (`embedding_service.py`)
2. Save message + embedding to Supabase
3. Extract knowledge facts from the message (`knowledge_extractor.py`)
4. Semantic search for relevant past messages → inject into agent `_chat_ctx`

Memory usage of ~900MB is expected (embedding model ~200-300MB + framework overhead).

### Tool Categories

All tool categories are optional with graceful degradation (import wrapped in `try/except`):

| Module | Capability |
|---|---|
| `task_tools.py` / `task_executor.py` | Reminders, to-dos, scheduled tasks |
| `calendar_tools.py` | Google Calendar read/write |
| `web_search_tools.py` | Tavily-powered web search |
| `project_tools.py` | Project CRUD |
| `goal_tools.py` | Goals + milestones |
| `routine_tools.py` | Daily/weekly habits + streak tracking |
| `sync_tools.py` | Morning/evening sync sessions |
| `layout_generator.py` | Dynamic dashboard layout generation |

### HTTP API (FastAPI)

Runs on a background thread alongside the LiveKit agent. Provides:
- `GET /layout/{user_id}` — returns widget layout for the dashboard
- `/api/chat` — text chat endpoint (same Gemini LLM, same `ContextBuilder`)
- `/api/conversations` — conversation history
- `/api/auth/*` — user authentication (register, login, `/me`)
- `/api/projects`, `/api/goals`, `/api/routines`, `/api/tasks`, `/api/dashboard` — CRUD for all domains

### Session Context

`session_context.py` holds the current `user_id` as a process-level singleton so tool functions can access it without being passed the session explicitly.

### Central Task Hub

`task_executor.py` polls `task_queue` (Supabase) for scheduled tasks. When a task (e.g., a reminder) is due, it calls `announce_to_user()` which invokes `session.say()` on the active agent session.

### Testing

Tests are in `tests/` and use the LiveKit agent evaluation framework. Tests instantiate an `AgentSession` with a lightweight LLM and call `session.run(user_input=...)`, then evaluate responses with `result.expect.next_event().is_message().judge(llm, intent=...)`. Always use TDD when modifying agent instructions, tool descriptions, or workflows — write the test first, then iterate.

---

## Key Configuration

### Frontend hardcoded values

These are duplicated across files and need updating together if the VPS changes:

- VPS IP `147.93.105.133` in `services/api.ts`, `services/authApi.ts`, `services/chatApi.ts`, `hooks/useLayoutFromAPI.ts`
- Token server port `3001` in `hooks/useConnectionDetails.ts`
- LiveKit Cloud URL in `hooks/useConnectionDetails.ts`

### Backend `.env.local` vs `.env`

`.env.local` is loaded first and overrides `.env`. The `load_dotenv(".env.local")` call appears at the top of `src/agent.py`. The `src/.env.local` is a second copy used when running from inside `src/`.

### Android native config

The app bundle ID is `com.yavdhi.arjun`. `android/app/src/main/java/com/yavdhi/arjun/` contains the native `MainActivity` and `MainApplication` (new architecture enabled). Network security config allows cleartext HTTP for VPS communication.
