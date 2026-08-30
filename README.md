# Arjun — Real-Time Voice AI Assistant

A cross-platform mobile voice assistant built with **React Native, TypeScript, Expo, and LiveKit**. The project explores real-time voice interaction, streaming transcriptions, camera/screen-sharing controls, and native mobile capabilities.

> **Portfolio project:** built to demonstrate mobile architecture, real-time communication, React Native development, and Android platform integration.

## Highlights

- 🎙️ **Real-time voice conversations** with an AI agent using LiveKit
- 💬 **Streaming transcription and text chat** over LiveKit data streams
- 📱 **Android & iOS** support through React Native and Expo
- 🧩 **Native Android integration** alongside the React Native layer
- 🎥 Camera controls and screen-sharing support
- ✨ Animated assistant state visualization for connection and conversation states
- 🔐 Secure local storage support through Expo SecureStore
- 🧪 TypeScript, ESLint, and Jest-based test tooling
- 🧱 Expo's New Architecture with Hermes

## Architecture

The application is organized around a small set of focused responsibilities:

```text
React Native / TypeScript
        │
        ├── Expo Router — navigation and screen structure
        │
        ├── Assistant UI — conversation and interaction layer
        │
        ├── Custom hooks
        │     ├── Connection/token management
        │     └── LiveKit transcription stream handling
        │
        ├── LiveKit
        │     ├── Voice/audio session
        │     ├── Participants
        │     └── Data streams / transcriptions
        │
        └── Native Android layer
              └── Android-specific platform integration
```

The assistant screen derives its UI state from the LiveKit room lifecycle and participant state, distinguishing between **connecting**, **waking**, and **connected** states. Transcription segments are merged by stream segment ID so incremental text updates can be rendered as a conversation develops.

## Technology Stack

| Area | Technologies |
| --- | --- |
| Mobile | React Native 0.81, Expo 54 |
| Language | TypeScript 5 |
| Android | Kotlin, Android SDK |
| Real-time communication | LiveKit |
| Navigation | Expo Router, React Navigation |
| Rendering | Hermes, React Native Skia |
| Async / platform APIs | Expo modules, React Native APIs |
| Testing | Jest, jest-expo |
| Quality | ESLint, TypeScript type checking |

## Project Structure

```text
Arjun/
├── app/                         # Expo Router screens and UI
│   ├── (start)/                 # Landing screen
│   └── assistant/               # Voice assistant experience
│       ├── index.tsx            # Session and room UI
│       └── ui/                  # Reusable assistant components
├── hooks/                       # Application-level React hooks
├── constants/                   # Shared configuration and styling
├── android/                     # Native Android project
├── assets/                      # Images and static assets
├── app.json                     # Expo configuration
└── package.json                 # Dependencies and development scripts
```

## Getting Started

### Prerequisites

- Node.js 18+
- npm or Yarn
- Android Studio + Android SDK for Android development
- Xcode + CocoaPods for iOS development on macOS

### Installation

```bash
git clone <repository-url>
cd Arjun
npm install
```

### Configuration

The mobile client obtains a LiveKit access token from a token service before connecting to LiveKit Cloud.

For local development, configure the token-service endpoint in `hooks/useConnectionDetails.ts`, or replace the implementation with your own token-service configuration.

**Do not commit LiveKit API keys, access tokens, or other credentials to the repository.** Use environment variables or a secure backend for production deployments.

### Run

```bash
# Start Expo development server
npm start

# Android
npm run android

# iOS
npm run ios

# Web
npm run web
```

### Quality checks

```bash
npm run lint
npm run typescript
npm run ci:test
```

## Engineering Notes

### Real-time transcription

LiveKit text streams are consumed incrementally. The transcription hook keeps segments keyed by their LiveKit segment ID and merges incoming chunks into the existing segment, allowing partial transcription updates to become final messages without duplicating entries.

### Connection lifecycle

The assistant UI derives its visual state from the LiveKit room state and the presence of the AI agent. This keeps connection feedback separate from the conversation UI and provides explicit handling for connecting, agent startup, and active-session states.

### Native Android

The repository includes a native Android project in addition to the React Native application. This provides a path for Android-specific functionality that cannot or should not be implemented purely in JavaScript.

## Current Scope

This repository is a **development/portfolio project**, not a production service. The LiveKit token service and deployment infrastructure are intentionally environment-specific and should be configured separately when deploying the application.

## License

See [LICENSE](LICENSE) for license information.
