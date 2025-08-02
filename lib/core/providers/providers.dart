import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../services/storage_service.dart';
import '../services/platform_service.dart';
import '../services/wget_service.dart';
import '../models/clone_task.dart';
import '../models/app_settings.dart';

// Service Providers
final storageServiceProvider = Provider<StorageService>((ref) {
  return StorageService();
});

final platformServiceProvider = Provider<PlatformService>((ref) {
  return PlatformService();
});

final wgetServiceProvider = Provider<WgetService>((ref) {
  return WgetService();
});

// Settings Provider
final appSettingsProvider = StreamProvider<AppSettings>((ref) async* {
  final storage = ref.watch(storageServiceProvider);
  final initialSettings = await storage.getSettings();
  yield initialSettings;
  
  await for (final settings in storage.watchSettings()) {
    if (settings != null) {
      yield settings;
    }
  }
});

// Clone Tasks Provider
final cloneTasksProvider = StreamProvider<List<CloneTask>>((ref) {
  final storage = ref.watch(storageServiceProvider);
  return storage.watchTasks();
});

// Current Clone Task Provider
final currentCloneTaskProvider = StateNotifierProvider<CurrentCloneTaskNotifier, CloneTask?>((ref) {
  return CurrentCloneTaskNotifier();
});

class CurrentCloneTaskNotifier extends StateNotifier<CloneTask?> {
  CurrentCloneTaskNotifier() : super(null);

  void setTask(CloneTask task) {
    state = task;
  }

  void clearTask() {
    state = null;
  }

  void updateProgress(double progress) {
    if (state != null) {
      state = state!..progress = progress;
    }
  }

  void updateStatus(CloneStatus status) {
    if (state != null) {
      state = state!..status = status;
    }
  }
}

// Clone Output Provider
final cloneOutputProvider = StateNotifierProvider<CloneOutputNotifier, List<String>>((ref) {
  return CloneOutputNotifier();
});

class CloneOutputNotifier extends StateNotifier<List<String>> {
  CloneOutputNotifier() : super([]);

  void addOutput(String output) {
    state = [...state, output];
  }

  void clearOutput() {
    state = [];
  }
}

// Theme Mode Provider
final themeModeProvider = StateNotifierProvider<ThemeModeNotifier, ThemeMode>((ref) {
  return ThemeModeNotifier(ref);
});

class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  final Ref ref;
  
  ThemeModeNotifier(this.ref) : super(ThemeMode.system) {
    _loadThemeMode();
  }

  void _loadThemeMode() async {
    final settingsAsync = await ref.read(appSettingsProvider.future);
    state = settingsAsync.themeMode;
  }

  void setThemeMode(ThemeMode mode) async {
    state = mode;
    final storage = ref.read(storageServiceProvider);
    final settings = await storage.getSettings();
    settings.themeMode = mode;
    await storage.updateSettings(settings);
  }
}

// Platform Info Provider
final platformInfoProvider = FutureProvider<Map<String, dynamic>>((ref) async {
  final platformService = ref.watch(platformServiceProvider);
  return await platformService.getDeviceInfo();
});

// Default Download Path Provider
final defaultDownloadPathProvider = FutureProvider<String>((ref) async {
  final platformService = ref.watch(platformServiceProvider);
  return await platformService.getDefaultDownloadPath();
});

// Wget Availability Provider
final wgetAvailableProvider = FutureProvider<bool>((ref) async {
  final wgetService = ref.watch(wgetServiceProvider);
  return await wgetService.isWgetAvailable();
});