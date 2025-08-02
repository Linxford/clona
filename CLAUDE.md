# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Clona is a cross-platform Flutter application that allows users to clone entire websites using the wget utility. The app targets Windows, macOS, Linux, Android, and iOS platforms with a premium, responsive UI.

## Key Architecture Decisions

1. **Platform-specific wget integration**: The app bundles wget binaries for each desktop platform (Windows/macOS/Linux) in the assets folder, while mobile platforms (Android/iOS) display a "Desktop only" message.

2. **State Management**: Use either `hooks_riverpod` or `flutter_bloc` for clean state separation and reactive UI updates.

3. **Routing**: Implement navigation using `go_router` or `auto_route` for type-safe, declarative routing.

4. **Local Storage**: Use `hive` or `isar` for persistent storage of download history and app settings.

5. **Platform Detection**: Use `Platform.isWindows`, `Platform.isMacOS`, etc. to determine which wget binary to use and handle platform-specific UI/UX differences.

## Essential Commands

```bash
# Install dependencies
flutter pub get

# Run the app
flutter run -d windows  # For Windows
flutter run -d macos    # For macOS  
flutter run -d linux    # For Linux
flutter run             # For connected mobile device

# Build for production
flutter build windows
flutter build macos
flutter build linux
flutter build apk
flutter build ios

# Run tests
flutter test

# Analyze code
flutter analyze

# Format code
dart format .
```

## Project Structure

```
clona/
├── lib/
│   ├── main.dart
│   ├── core/
│   │   ├── services/
│   │   │   └── wget_service.dart    # Platform-specific wget execution
│   │   └── models/
│   ├── features/
│   │   ├── cloning/
│   │   ├── history/
│   │   └── settings/
│   └── shared/
│       ├── widgets/
│       └── themes/
├── assets/
│   └── bin/
│       ├── win/wget.exe
│       ├── mac/wget
│       └── linux/wget
└── test/
```

## Critical Implementation Notes

1. **wget Binary Handling**: 
   - Bundle wget binaries in `assets/bin/` for each desktop platform
   - Set executable permissions at runtime for macOS/Linux
   - Use `Process.run()` with the appropriate binary path based on the platform

2. **Download Management**:
   - Store downloads in a user-selected directory (with platform-appropriate defaults)
   - Track download history with metadata (URL, timestamp, location, size)
   - Implement proper error handling for failed clones

3. **UI/UX Considerations**:
   - Responsive layout supporting all screen sizes
   - Platform-native design (Material 3 for Android, Cupertino for iOS, native desktop feel)
   - Live terminal output display during cloning process
   - Progress indicators and status updates

4. **Platform Limitations**:
   - Desktop: Full wget functionality with bundled binaries
   - Mobile: View-only mode for history, no cloning capability