# Arjun - Voice Assistant App
# Complete User Manual

## Table of Contents
1. [Introduction](#introduction)
2. [Getting Started](#getting-started)
3. [Authentication](#authentication)
4. [Home Screen (Dashboard)](#home-screen-dashboard)
5. [Projects](#projects)
6. [Goals & Routines](#goals--routines)
7. [Chat](#chat)
8. [Voice Assistant](#voice-assistant)
9. [Settings](#settings)
10. [AI Capabilities](#ai-capabilities)
11. [Troubleshooting](#troubleshooting)

---

## Introduction

**Arjun** is a powerful AI-powered voice and text assistant application built for Android and iOS. It enables real-time voice and text interactions with an AI agent that can help you manage:

- 📋 **Projects** - Create and track project progress
- 🎯 **Goals** - Set goals with milestones and track achievements
- 🔄 **Routines** - Build daily/weekly habits with streak tracking
- ⏰ **Reminders** - Set time-based reminders
- 📅 **Calendar** - Manage Google Calendar events
- 🔍 **Web Search** - Get current events, weather, and real-time information

### Key Features

| Feature | Description |
|---------|-------------|
| 🎤 Voice Interaction | Real-time voice communication with AI agent |
| 💬 Text Chat | Send and receive text messages |
| 📹 Camera Support | Enable/disable camera during voice sessions |
| 🖥️ Screen Sharing | Share your screen with the agent |
| 🎨 Agent Visualization | Visual representation of the AI agent |
| 🔐 Biometric Login | Quick login with fingerprint |

---

## Getting Started

### App Installation

The app is available for:
- **Android** - APK installation or Google Play Store
- **iOS** - TestFlight or App Store
- **Web** - Browser-based access

### First Launch

When you first open the app, you'll see the **Login Screen**. If you don't have an account, you'll need to register first.

---

## Authentication

### Registration (Sign Up)

1. On the login screen, tap **"Register"** at the bottom
2. Fill in the required fields:
   - **Full Name** - Your display name
   - **Email** - Valid email address
   - **Password** - Minimum 6 characters
   - **Confirm Password** - Re-enter your password
3. Tap **"Create Account"**
4. Upon successful registration, you'll be automatically logged in

![Registration Fields]
- 👤 Full Name
- 📧 Email  
- 🔒 Password
- 🔒 Confirm Password

### Login

1. Enter your **Email** and **Password**
2. Tap **"Login"**
3. Alternatively, if biometric login is enabled, tap the **fingerprint icon** to use fingerprint authentication

### Biometric Authentication

If your device supports it and you've enabled biometric login:
- A **fingerprint icon** will appear below the login button
- Tap it to authenticate using your fingerprint
- This provides quick access without entering credentials

---

## Home Screen (Dashboard)

The Home Screen displays an overview of your productivity data organized in widgets.

### Dashboard Overview

The dashboard shows:

| Widget | Information Displayed |
|--------|----------------------|
| **Tasks** | Pending and completed task counts |
| **Goals** | Active and achieved goal counts, list of active goals |
| **Routines** | Active count, weekly completions, routines with streaks |
| **Projects** | Active project count and list |

### Navigation

From the dashboard, you can:
- **Tap on a goal** → Navigate to Goals screen
- **Tap on a routine** → Navigate to Goals screen
- **Tap on a project** → Navigate to Projects screen

### Refresh Data

- **Pull down** on the screen to refresh all dashboard data

---

## Projects

### Accessing Projects

Tap the **"Projects"** tab in the bottom navigation bar (folder icon).

### Project List View

The Projects screen displays:
- **Total project count** at the top
- **Status filter chips** - Filter by: All, Active, Paused, Completed, Archived
- **Project cards** - Showing project details

### Project Card Information

Each project card displays:
- **Project Name**
- **Description** (if provided)
- **Status** (Active/Paused/Completed/Archived)
- **Priority** (Low/Medium/High)
- **Category** (if set)
- **Due Date** (if set)

### Filtering Projects

1. At the top of the screen, scroll horizontally through the filter chips
2. Tap a filter to show only projects with that status:
   - **All** - Shows all projects
   - **Active** - Currently in progress
   - **Paused** - Temporarily stopped
   - **Completed** - Finished projects
   - **Archived** - Old/closed projects

### Creating Projects

Projects are created through the AI assistant (chat or voice):
- Say: *"Create a project called Website Redesign"*
- Or type: *"Create a new project for Q1 Marketing Campaign"*

### Refresh Data

- **Pull down** on the screen to refresh the project list

---

## Goals & Routines

### Accessing Goals

Tap the **"Goals"** tab in the bottom navigation bar (trophy icon).

### Goal List View

The Goals screen displays your goals along with linked routines.

### Filter Options

**Status Filters:**
- All
- Active
- Achieved
- Abandoned

**Category Filters:**
- All
- Health
- Career
- Financial
- Personal
- Learning
- Custom

### Goal Card Information

Each goal card shows:
- **Goal Title**
- **Description**
- **Category** (with icon)
- **Status** (Active/Achieved/Abandoned)
- **Target Date** (if set)
- **Progress** - Visual progress bar showing milestone completion
- **Milestones** - List of milestone tasks with checkmarks
- **Linked Routines** - Daily/weekly habits tied to this goal

### Milestones

Goals can have milestones that track progress:
- ✅ Completed milestones show a checkmark
- ⬜ Incomplete milestones can be completed by tapping

### Routines

Routines are recurring tasks linked to goals:
- **Daily routines** - Complete once per day
- **Weekly routines** - Complete on specific days
- **Streaks** - Track consecutive completions
- Tap **"Complete"** on a routine to log today's completion

### Creating Goals & Routines

Use the AI assistant:
- *"Create a goal to learn Python by March"*
- *"Add a daily routine to practice coding for 30 minutes"*
- *"Set a weekly routine to review my finances every Sunday"*

---

## Chat

### Accessing Chat

Tap the **"Chat"** tab in the bottom navigation bar (chat bubbles icon).

### Chat Interface

The chat screen provides a text-based conversation with the AI assistant.

**Header Bar:**
- **Menu button** (☰) - Opens past conversations drawer
- **Title** - "Chat"
- **New chat button** (+) - Starts a fresh conversation

### Sending Messages

1. Type your message in the input field at the bottom
2. Tap the **send button** (arrow icon) to send
3. Wait for the AI response
4. A "Thinking..." indicator shows while the AI processes

### Switching to Voice

Tap the **microphone button** in the chat bar to switch to Voice Assistant mode.

### Conversation History

**Access past conversations:**
1. Tap the **menu button** (☰) in the header
2. A drawer slides in from the left showing all conversations
3. Each conversation shows:
   - Preview of the last message
   - Message count
   - Created/Updated timestamps
4. Tap a conversation to load its history
5. Tap outside the drawer to close it

### Starting New Conversations

Tap the **+ button** in the header to start a fresh conversation without previous context.

---

## Voice Assistant

### Accessing Voice Mode

From the Chat screen, tap the **microphone button** to enter Voice mode.

### Connecting

1. The app will show "Connecting to Voice Assistant..."
2. Wait for the connection to establish
3. You can tap **"Cancel"** to go back to Chat

### Voice Session Interface

Once connected, you'll see:

**Top Section:**
- **Agent Visualization** - Animated orb representing the AI

**Middle Section:**
- **Chat Log** - Real-time transcription of the conversation

**Bottom Section:**
- **Chat Bar** - Type messages while in voice mode
- **Control Bar** - Session controls

### Control Bar Buttons

| Button | Function |
|--------|----------|
| 🎤 Microphone | Toggle your microphone on/off |
| 📹 Camera | Toggle your camera on/off |
| 📺 Screen Share | Share your screen with the AI |
| 💬 Chat | Toggle chat visibility |
| 📞 End Call | Disconnect and return to Chat |

### Voice Interaction Tips

1. **Speak clearly** - The AI transcribes your speech in real-time
2. **Wait for response** - Let the AI finish speaking before talking
3. **View transcription** - All conversation is displayed as text
4. **Use chat alongside** - You can type while talking

### Ending Voice Session

Tap the **red phone button** to disconnect and return to the Chat screen.

---

## Settings

### Accessing Settings

Tap the **"Settings"** tab in the bottom navigation bar (gear icon).

### Available Settings

*Settings screen is currently under development.*

Future settings will include:
- Profile management
- Notification preferences
- Biometric login toggle
- Theme settings
- Account management

---

## AI Capabilities

The Arjun AI assistant can help you with various tasks through voice or text commands.

### Task Management

| Capability | Example Commands |
|------------|------------------|
| Create Reminders | *"Remind me to call John in 30 minutes"* |
| Queue Emails | *"Send an email to the team about the meeting"* |
| Schedule Tasks | *"Schedule a task to review the report tomorrow at 2pm"* |

### Calendar (Google Calendar)

| Capability | Example Commands |
|------------|------------------|
| Add Events | *"Add a meeting with Sarah tomorrow at 3pm"* |
| List Events | *"What's on my calendar this week?"* |
| Update Events | *"Move my dentist appointment to Friday"* |
| Delete Events | *"Cancel my 4pm meeting"* |

### Projects

| Capability | Example Commands |
|------------|------------------|
| Create Projects | *"Create a project called Mobile App Redesign"* |
| Set Priority | *"Make Website Redesign high priority"* |
| Update Status | *"Mark the Q1 Marketing project as completed"* |

### Goals

| Capability | Example Commands |
|------------|------------------|
| Create Goals | *"Set a goal to lose 10 pounds by June"* |
| Add Milestones | *"Add milestone: Join a gym by next week"* |
| Track Progress | *"How am I doing on my fitness goal?"* |
| Categorize | *"This is a health category goal"* |

### Routines

| Capability | Example Commands |
|------------|------------------|
| Create Routines | *"Create a daily routine to meditate for 10 minutes"* |
| Weekly Habits | *"Add a weekly routine to meal prep on Sundays"* |
| Check Streaks | *"What's my meditation streak?"* |
| Complete | *"Mark my workout routine as done"* |

### Web Search

| Capability | Example Commands |
|------------|------------------|
| Current Events | *"What's happening in the news today?"* |
| Weather | *"What's the weather like in New York?"* |
| General Info | *"Search for the best productivity techniques"* |

---

## Troubleshooting

### Login Issues

**Problem:** Cannot log in
- Check your email and password are correct
- Ensure you have an internet connection
- Try resetting your password

**Problem:** Biometric login not working
- Ensure biometric is enabled in Settings
- Re-register your fingerprint in device settings
- Fall back to email/password login

### Voice Connection Issues

**Problem:** Voice assistant won't connect
- Check your internet connection
- Ensure microphone permission is granted
- Try restarting the app
- Cancel and retry the connection

**Problem:** No audio output
- Check device volume
- Ensure Bluetooth is connected (if using headphones)
- Check audio permissions

### Chat Issues

**Problem:** Messages not sending
- Check internet connection
- Wait for any pending messages to complete
- Try starting a new conversation

**Problem:** AI not responding
- Wait a few moments longer
- Check for "Connection error" indicator
- Refresh and try again

### General Issues

**Problem:** App crashes or freezes
1. Close the app completely
2. Clear app cache (in device settings)
3. Restart the app
4. If persisting, reinstall the app

**Problem:** Data not loading
- Pull down to refresh
- Check internet connection
- Log out and log back in

### Permissions Required

Ensure these permissions are granted for full functionality:

| Permission | Purpose |
|------------|---------|
| Microphone | Voice recording for voice assistant |
| Camera | Video sharing during sessions |
| Internet | API communication |
| Calendar | Google Calendar integration |
| Bluetooth | Audio via Bluetooth devices |

---

## Quick Reference

### Bottom Navigation Tabs

| Tab | Icon | Screen |
|-----|------|--------|
| Home | 🏠 | Dashboard overview |
| Projects | 📁 | Project management |
| Goals | 🏆 | Goals and routines |
| Chat | 💬 | Text chat with AI |
| Settings | ⚙️ | App settings |

### Common Gestures

| Gesture | Action |
|---------|--------|
| Pull down | Refresh data |
| Swipe left/right | Navigate between filter chips |
| Tap | Select item or action |
| Long press | Additional options (where available) |

### Keyboard Shortcuts (Web)

| Shortcut | Action |
|----------|--------|
| Enter | Send message |
| Esc | Cancel/Close modal |

---

## Support

For additional help or to report issues, contact the development team or refer to the technical documentation in the repository.

---

*Last Updated: December 2024*
*App Version: 1.0.0*
