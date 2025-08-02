import 'package:isar/isar.dart';

part 'app_settings.g.dart';

@collection
class AppSettings {
  Id id = 1; // Single instance
  
  String defaultDownloadPath = '';
  bool deepCloneDefault = true;
  bool downloadMediaDefault = true;
  int recursionDepthDefault = 5;
  bool zipAfterDownloadDefault = false;
  bool autoOpenAfterDownload = false;
  
  @enumerated
  ThemeMode themeMode = ThemeMode.system;
  
  // Custom wget path (optional)
  String? customWgetPath;
  
  // Terminal settings
  int maxTerminalLines = 1000;
  bool showTerminalTimestamps = true;
}

enum ThemeMode {
  system,
  light,
  dark,
}