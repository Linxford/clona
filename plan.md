Build a full production-ready cross-platform Flutter application (Windows, macOS, Linux, Android, iOS) with a premium, responsive UI that allows users to clone entire websites using the `wget` utility (on desktop platforms). The app must be well-architected and visually impressive.

✅ Features:

1. 🔥 **Premium UI/UX**
   - Use `flutter_hooks`, `flutter_riverpod` or `flutter_bloc` for state management
   - Layout must be **fully responsive**: support for all screen sizes and orientations
   - Use `flutter_neumorphic`, `flutter_animate`, or `flutter_ui_kit` for modern, aesthetic UI components
   - Smooth transitions, button animations, custom typography
   - Native macOS/Windows/Linux design feel on desktop
   - Material 3 on Android, Cupertino on iOS

2. 📥 **Core Functionality**
   - Input for website URL
   - Folder picker (desktop) or auto default path
   - Start button to initiate website cloning
   - Live terminal output/log viewer (scrollable)
   - Clone status (success, error, progress)
   - Progress bar and real-time state updates
   - Show size of downloaded site

3. 📁 **Download History**
   - Persistent local storage of past clones with:
     - URL
     - Date/time
     - Download location
   - Option to re-open, delete, or zip downloads
   - History stored using `hive` or `isar`

4. 🛠 **Platform Support**
   - On **Windows/macOS/Linux**:
     - Run `wget` using `Process.start()` or `Process.run()` in Dart
     - Show errors if `wget` is missing; offer install instructions (e.g., `brew`, `apt`, `choco`)
   - On **Android/iOS**:
     - Disable cloning and show: “Available on Desktop only — coming soon to mobile”
     - Still allow viewing history/downloads

5. ⚙️ **Settings Page**
   - Change default download directory (desktop)
   - Enable/disable deep cloning
   - Toggle media (images, videos, audio)
   - Zip cloned sites after download
   - Select depth level for recursion

6. 🌐 **Export & Preview**
   - Open cloned site in browser or file explorer
   - Export full site as ZIP
   - View embedded local preview using `webview_flutter` (optional)

7. ✨ **Technical Stack**
   - `go_router` or `auto_route` for routing
   - `hooks_riverpod` or `flutter_bloc` for clean state separation
   - `flutter_dotenv` for config (if needed)
   - `get_it` or `riverpod` for service injection
   - `flutter_launcher_icons` and `flutter_native_splash` setup
   - CI/CD ready, modular folder structure, null safety enabled

8. 📱 **Extra**
   - Support for dark/light themes
   - Modern icon pack
   - Splash screen
   - Desktop tray menu

💡 Use best practices throughout. Output only clean, complete Flutter code. Explain platform-specific differences where needed (e.g., folder access, process spawning, missing `wget`).


Include the `wget` binary bundled within the application for each supported desktop OS (Windows, macOS, Linux):

- ✅ On Windows:
  - Bundle `wget.exe` inside the app assets (e.g., under `assets/bin/win/wget.exe`)
  - When cloning, use `Process.run('assets/bin/win/wget.exe', [...args])`

- ✅ On macOS:
  - Bundle the compiled `wget` binary (e.g., `assets/bin/mac/wget`)
  - Make it executable using `chmod +x`
  - Call via `Process.run('./assets/bin/mac/wget', [...args])`

- ✅ On Linux:
  - Bundle `wget` ELF binary (`assets/bin/linux/wget`)
  - Ensure permissions are set to executable at runtime

- ❌ On Android/iOS:
  - Since native process execution isn't available, show a notice: "Site cloning is only available on desktop platforms."

Ensure the app:
- Uses platform detection (`Platform.isWindows`, `Platform.isMacOS`, etc.) to choose the correct binary
- Verifies executable permissions (especially on macOS/Linux) at runtime
- Handles fallback if the binary fails (e.g., shows an error: “wget failed to run”)

Optional: provide a fallback option where users can select a custom `wget` path from system if built-in one fails






Yes — **bundling `wget`** directly into your Flutter desktop app (Windows, macOS, Linux) is an excellent idea — especially for **non-technical users** who won't want to install `wget` manually.

Here's a breakdown of how you can **bundle `wget` per OS**, and how to instruct Cursor to do this in your final app:

---

## ✅ Updated Cursor Instructions to Bundle `wget`

Add this to the Cursor prompt (or include in your main prompt if you reuse it):

```prompt
Include the `wget` binary bundled within the application for each supported desktop OS (Windows, macOS, Linux):

- ✅ On Windows:
  - Bundle `wget.exe` inside the app assets (e.g., under `assets/bin/win/wget.exe`)
  - When cloning, use `Process.run('assets/bin/win/wget.exe', [...args])`

- ✅ On macOS:
  - Bundle the compiled `wget` binary (e.g., `assets/bin/mac/wget`)
  - Make it executable using `chmod +x`
  - Call via `Process.run('./assets/bin/mac/wget', [...args])`

- ✅ On Linux:
  - Bundle `wget` ELF binary (`assets/bin/linux/wget`)
  - Ensure permissions are set to executable at runtime

- ❌ On Android/iOS:
  - Since native process execution isn't available, show a notice: "Site cloning is only available on desktop platforms."

Ensure the app:
- Uses platform detection (`Platform.isWindows`, `Platform.isMacOS`, etc.) to choose the correct binary
- Verifies executable permissions (especially on macOS/Linux) at runtime
- Handles fallback if the binary fails (e.g., shows an error: “wget failed to run”)

Optional: provide a fallback option where users can select a custom `wget` path from system if built-in one fails
```

---

## 📦 Where to Get `wget` Binaries

You’ll need to pre-bundle these in your Flutter app:

### ✅ Windows

* Get from [EzWinPorts](http://gnuwin32.sourceforge.net/packages/wget.htm) or MSYS/Chocolatey
* Rename to `wget.exe` and store in your Flutter app under `assets/bin/win/`

### ✅ macOS & Linux

* You can compile statically:

  ```bash
  brew install wget
  cp $(which wget) ./assets/bin/mac/wget
  chmod +x ./assets/bin/mac/wget
  ```

  or use static prebuilt binaries like from:

  * [https://eternallybored.org/misc/wget/](https://eternallybored.org/misc/wget/) (Windows)
  * [https://ftp.gnu.org/gnu/wget/](https://ftp.gnu.org/gnu/wget/) (Linux/macOS source)

---

## 📁 Flutter Asset Handling

In `pubspec.yaml`:

```yaml
flutter:
  assets:
    - assets/bin/win/wget.exe
    - assets/bin/mac/wget
    - assets/bin/linux/wget
```

Use `path_provider` or `Platform.script.toFilePath()` to get proper working path.

---

## 🛡️ Final Note

Bundling `wget` simplifies onboarding, but:

* You should respect the [GNU GPL license](https://www.gnu.org/licenses/gpl-3.0.html) — include the `wget` license in your app
* Make sure to keep the binary updated for security


