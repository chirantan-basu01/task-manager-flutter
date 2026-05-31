# Smart Task Manager

A Flutter-based task management application with offline-first architecture and sync capabilities. The app allows users to create, manage, and track tasks with seamless online/offline functionality.

![App Preview](screenshots/app_preview.png)

## Features

- **Task Management** - Create, edit, and delete tasks with title and optional description
- **Offline-First Architecture** - Full functionality without internet connection using local storage
- **Online/Offline Toggle** - Manual control over connectivity mode with visual indicator
- **Auto Sync** - Automatically syncs pending changes when switching to online mode
- **Sync Status Tracking** - Visual indicators showing sync state (synced, pending, failed)
- **Retry Failed Syncs** - Ability to retry individual failed sync operations
- **Task Status Toggle** - Mark tasks as pending or completed with one tap
- **Pull-to-Refresh** - Refresh and sync tasks with pull gesture
- **Delete Confirmation** - Confirmation dialog to prevent accidental deletions
- **Empty State** - Friendly empty state when no tasks exist
- **Material Design 3** - Modern UI following Material Design guidelines

## Tech Stack

- **Flutter** - Cross-platform UI framework
- **Hive** - Lightweight, fast NoSQL database for local storage
- **UUID** - Unique identifier generation for tasks
- **intl** - Date formatting

## Architecture

The app follows a clean architecture pattern with separation of concerns:

```
lib/
├── enums/           # Enums for task and sync status
├── models/          # Data models (Task)
├── repositories/    # Data access layer
├── screens/         # UI screens
├── services/        # Business logic (Hive, Sync, API)
└── widgets/         # Reusable UI components
```

## Getting Started

### Prerequisites

- Flutter SDK (^3.10.0)
- Dart SDK
- iOS Simulator / Android Emulator / Physical Device

### Installation

1. Clone the repository
   ```bash
   git clone https://github.com/chirantan-basu01/task-manager-flutter.git
   cd task-manager-flutter
   ```

2. Install dependencies
   ```bash
   flutter pub get
   ```

3. Generate Hive adapters
   ```bash
   flutter pub run build_runner build
   ```

4. Run the app
   ```bash
   flutter run
   ```

## Usage

1. **Add Task** - Tap the + button to create a new task
2. **Edit Task** - Tap on any task card to edit it
3. **Toggle Status** - Tap the status badge (Pending/Completed) to toggle
4. **Delete Task** - Tap the delete icon and confirm
5. **Toggle Online Mode** - Use the switch in the app bar to go online/offline
6. **Sync** - Pull down to refresh and sync pending changes
7. **Retry Sync** - Tap the retry icon on failed sync items

## License

This project is open source and available under the MIT License.