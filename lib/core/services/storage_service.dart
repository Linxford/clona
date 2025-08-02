import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import '../models/clone_task.dart';
import '../models/app_settings.dart';

class StorageService {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  Isar? _isar;

  Future<Isar> get isar async {
    if (_isar == null || !_isar!.isOpen) {
      await _openDatabase();
    }
    return _isar!;
  }

  Future<void> _openDatabase() async {
    final dir = await getApplicationDocumentsDirectory();
    _isar = await Isar.open(
      [CloneTaskSchema, AppSettingsSchema],
      directory: dir.path,
      name: 'clona_database',
    );
  }

  Future<void> close() async {
    await _isar?.close();
  }

  // Clone Task Methods
  Future<List<CloneTask>> getAllTasks() async {
    final db = await isar;
    return await db.cloneTasks.where().sortByCreatedAtDesc().findAll();
  }

  Future<CloneTask?> getTask(int id) async {
    final db = await isar;
    return await db.cloneTasks.get(id);
  }

  Future<int> saveTask(CloneTask task) async {
    final db = await isar;
    return await db.writeTxn(() async {
      return await db.cloneTasks.put(task);
    });
  }

  Future<void> updateTask(CloneTask task) async {
    final db = await isar;
    await db.writeTxn(() async {
      await db.cloneTasks.put(task);
    });
  }

  Future<bool> deleteTask(int id) async {
    final db = await isar;
    return await db.writeTxn(() async {
      return await db.cloneTasks.delete(id);
    });
  }

  Future<void> deleteAllTasks() async {
    final db = await isar;
    await db.writeTxn(() async {
      await db.cloneTasks.clear();
    });
  }

  Stream<List<CloneTask>> watchTasks() async* {
    final db = await isar;
    yield* db.cloneTasks.where().watch(fireImmediately: true);
  }

  // App Settings Methods
  Future<AppSettings> getSettings() async {
    final db = await isar;
    final settings = await db.appSettings.get(1);
    if (settings == null) {
      // Create default settings
      final defaultSettings = AppSettings();
      await db.writeTxn(() async {
        await db.appSettings.put(defaultSettings);
      });
      return defaultSettings;
    }
    return settings;
  }

  Future<void> updateSettings(AppSettings settings) async {
    final db = await isar;
    await db.writeTxn(() async {
      await db.appSettings.put(settings);
    });
  }

  Stream<AppSettings?> watchSettings() async* {
    final db = await isar;
    yield* db.appSettings.watchObject(1, fireImmediately: true);
  }
}