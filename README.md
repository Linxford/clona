# Clona - Website Cloner

A premium cross-platform Flutter application that allows users to clone entire websites using the wget utility. Built with a modern, responsive UI that works seamlessly across Windows, macOS, Linux, Android, and iOS.

## Features

- 🌐 **Clone Entire Websites** - Download complete websites for offline browsing
- 💻 **Cross-Platform** - Works on Windows, macOS, Linux, Android, and iOS
- 🎨 **Premium UI/UX** - Modern design with smooth animations and responsive layouts
- 📊 **Live Progress Tracking** - Real-time terminal output and progress indicators
- 📁 **Download History** - Track all your cloned websites with detailed metadata
- ⚙️ **Customizable Settings** - Configure download depth, media files, and more
- 🌓 **Dark/Light Theme** - Automatic theme switching based on system preferences
- 📦 **ZIP Export** - Compress cloned sites for easy sharing

## Screenshots

<table>
  <tr>
    <td>Home Screen</td>
    <td>Cloning Progress</td>
    <td>History</td>
  </tr>
  <tr>
    <td><img src="docs/screenshots/home.png" width="250"></td>
    <td><img src="docs/screenshots/cloning.png" width="250"></td>
    <td><img src="docs/screenshots/history.png" width="250"></td>
  </tr>
</table>

## Getting Started

### Prerequisites

- Flutter SDK (3.0 or higher)
- Dart SDK (3.0 or higher)
- Platform-specific development tools:
  - **Windows**: Visual Studio with C++ development tools
  - **macOS**: Xcode
  - **Linux**: Development libraries (build-essential, etc.)
  - **Android**: Android Studio or Android SDK
  - **iOS**: Xcode and CocoaPods

### Installation

1. Clone the repository:
```bash
git clone https://github.com/yourusername/clona.git
cd clona
```

2. Install dependencies:
```bash
flutter pub get
```

3. Generate necessary files:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

4. Add wget binaries:
   - Download platform-specific wget binaries
   - Place them in the appropriate directories:
     - Windows: `assets/bin/win/wget.exe`
     - macOS: `assets/bin/mac/wget`
     - Linux: `assets/bin/linux/wget`

5. Run the app:
```bash
flutter run
```

## Building for Production

### Desktop Platforms

```bash
# Windows
flutter build windows

# macOS
flutter build macos

# Linux
flutter build linux
```

### Mobile Platforms

```bash
# Android
flutter build apk
flutter build appbundle

# iOS
flutter build ios
```

## Architecture

The app follows a clean architecture pattern with:

- **Riverpod** for state management
- **GoRouter** for navigation
- **Isar** for local database
- **Platform-specific services** for OS integration

### Project Structure

```
lib/
├── core/
│   ├── models/         # Data models
│   ├── providers/      # Riverpod providers
│   └── services/       # Business logic
├── features/
│   ├── home/          # Home screen
│   ├── cloning/       # Download progress
│   ├── history/       # Download history
│   └── settings/      # App settings
└── shared/
    ├── themes/        # App theming
    └── widgets/       # Reusable widgets
```

## Platform Notes

### Desktop (Windows, macOS, Linux)
- Full wget functionality with bundled binaries
- Native file system integration
- System tray support (planned)

### Mobile (Android, iOS)
- View-only mode for download history
- No direct website cloning (platform limitations)
- Share and export functionality

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

### Third-party Licenses

- **wget**: GNU General Public License (GPL)
- See [licenses page](LICENSES.md) for all third-party licenses

## Acknowledgments

- Built with [Flutter](https://flutter.dev)
- Uses [wget](https://www.gnu.org/software/wget/) for website downloading
- Icons from [Material Design Icons](https://material.io/resources/icons/)

## Support

For support, email support@clona.app or open an issue on GitHub.