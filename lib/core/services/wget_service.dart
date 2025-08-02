import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'platform_service.dart';
import '../models/clone_task.dart';
import 'storage_service.dart';

class WgetService {
  static final WgetService _instance = WgetService._internal();
  factory WgetService() => _instance;
  WgetService._internal();

  final PlatformService _platformService = PlatformService();
  final StorageService _storageService = StorageService();
  Process? _currentProcess;
  StreamController<String>? _outputController;
  StreamController<double>? _progressController;
  StreamController<DownloadStats>? _statsController;
  Timer? _sizeUpdateTimer;
  CloneTask? _currentTask;
  final StringBuffer _errorBuffer = StringBuffer();

  Future<String> _getWgetExecutablePath() async {
    try {
      // First check if custom wget path is set
      final settings = await _storageService.getSettings();
      if (settings.customWgetPath != null && settings.customWgetPath!.isNotEmpty) {
        final customFile = File(settings.customWgetPath!);
        if (await customFile.exists()) {
          return customFile.path;
        }
      }
      
      // Use bundled wget binary
      final assetPath = _platformService.getWgetBinaryPath();
      
      // Copy binary from assets to temp directory
      final tempDir = await getTemporaryDirectory();
      final wgetDir = Directory('${tempDir.path}/clona_wget');
      if (!await wgetDir.exists()) {
        await wgetDir.create(recursive: true);
      }
      
      String fileName = 'wget';
      if (_platformService.isWindows) {
        fileName = 'wget.exe';
      }
      
      final wgetFile = File('${wgetDir.path}/$fileName');
      
      // Copy binary from assets if it doesn't exist or is outdated
      if (!await wgetFile.exists()) {
        try {
          final data = await rootBundle.load(assetPath);
          final bytes = data.buffer.asUint8List();
          await wgetFile.writeAsBytes(bytes);
          
          // Make executable on Unix systems
          if (_platformService.isMacOS || _platformService.isLinux) {
            await Process.run('chmod', ['+x', wgetFile.path]);
          }
        } catch (e) {
          throw WgetBinaryMissingException(
            'wget binary not found in assets. Please ensure wget binaries are placed in:\n'
            '- Windows: assets/bin/win/wget.exe\n'
            '- macOS: assets/bin/mac/wget\n'
            '- Linux: assets/bin/linux/wget\n\n'
            'Error: $e',
          );
        }
      }
      
      // Verify the binary works
      try {
        final result = await Process.run(wgetFile.path, ['--version']);
        if (result.exitCode != 0) {
          throw WgetBinaryMissingException(
            'wget binary exists but failed to execute. Exit code: ${result.exitCode}\n'
            'Error: ${result.stderr}',
          );
        }
      } catch (e) {
        if (e is WgetBinaryMissingException) rethrow;
        throw WgetBinaryMissingException(
          'Failed to verify wget binary: $e\n'
          'You may need to manually select a wget binary in Settings.',
        );
      }
      
      return wgetFile.path;
    } catch (e) {
      if (e is WgetBinaryMissingException) rethrow;
      throw WgetBinaryMissingException('Failed to get wget executable: $e');
    }
  }

  Future<bool> isWgetAvailable() async {
    if (!_platformService.isDesktop) {
      return false;
    }
    
    try {
      final wgetPath = await _getWgetExecutablePath();
      final result = await Process.run(wgetPath, ['--version']);
      return result.exitCode == 0;
    } catch (e) {
      debugPrint('Wget availability check failed: $e');
      return false;
    }
  }

  Stream<String> get outputStream => _outputController?.stream ?? const Stream.empty();
  Stream<double> get progressStream => _progressController?.stream ?? const Stream.empty();
  Stream<DownloadStats> get statsStream => _statsController?.stream ?? const Stream.empty();

  Future<bool> hasInternetConnection() async {
    try {
      final List<ConnectivityResult> connectivityResult = await Connectivity().checkConnectivity();
      if (connectivityResult.contains(ConnectivityResult.none)) {
        return false;
      }
      
      // Perform actual connection test
      try {
        final result = await InternetAddress.lookup('google.com').timeout(
          const Duration(seconds: 5),
          onTimeout: () => [],
        );
        return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
      } catch (_) {
        return false;
      }
    } catch (e) {
      debugPrint('Internet connectivity check failed: $e');
      return false;
    }
  }

  Future<void> startClone(CloneTask task) async {
    if (!_platformService.isDesktop) {
      throw UnsupportedError('Website cloning is only available on desktop platforms');
    }
    
    // Check internet connectivity first
    if (!await hasInternetConnection()) {
      throw NoInternetException('No internet connection available. Please check your network settings.');
    }
    
    _currentTask = task;
    _outputController = StreamController<String>.broadcast();
    _progressController = StreamController<double>.broadcast();
    _statsController = StreamController<DownloadStats>.broadcast();
    
    try {
      final wgetPath = await _getWgetExecutablePath();
      
      // Build wget arguments
      final args = <String>[];
      
      // Basic options
      args.addAll([
        '--recursive',
        '--page-requisites',
        '--convert-links',
        '--adjust-extension',
        '--no-parent',
        '--restrict-file-names=windows',
        '--directory-prefix=${task.downloadPath}',
        '--tries=3',
        '--timeout=30',
        '--user-agent=Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36',
        '--no-check-certificate',
      ]);
      
      // Recursion depth
      if (task.deepClone) {
        args.add('--level=${task.recursionDepth}');
      } else {
        args.add('--level=1');
      }
      
      // Media download options
      if (!task.downloadMedia) {
        args.add('--reject=jpg,jpeg,png,gif,bmp,svg,mp4,avi,mov,mp3,wav,pdf,zip');
      }
      
      // Progress tracking
      args.add('--progress=bar:force');
      
      // Add URL
      args.add(task.url);
      
      // Ensure download directory exists
      final downloadDir = Directory(task.downloadPath);
      if (!await downloadDir.exists()) {
        await downloadDir.create(recursive: true);
        _outputController?.add('Created download directory: ${task.downloadPath}\n');
      }
      
      _outputController?.add('Starting clone of ${task.url}...\n');
      _outputController?.add('Command: $wgetPath ${args.join(' ')}\n\n');
      
      // Start the process
      _currentProcess = await Process.start(
        wgetPath,
        args,
        workingDirectory: task.downloadPath,
        mode: ProcessStartMode.normal,
      );
      
      // Start monitoring download size
      _startSizeMonitoring(task);
      
      // Handle stdout
      _currentProcess!.stdout
          .transform(utf8.decoder)
          .transform(const LineSplitter())
          .listen((line) {
        _outputController?.add('$line\n');
        _parseProgress(line);
        _parseDownloadInfo(line);
      });
      
      // Handle stderr
      _currentProcess!.stderr
          .transform(utf8.decoder)
          .transform(const LineSplitter())
          .listen((line) {
        _outputController?.add('[ERROR] $line\n');
        _errorBuffer.writeln(line);
      });
      
      // Wait for process to complete
      final exitCode = await _currentProcess!.exitCode;
      
      if (exitCode == 0) {
        _outputController?.add('\nClone completed successfully!\n');
        _progressController?.add(1.0);
      } else {
        String errorDetails = _errorBuffer.toString().trim();
        if (errorDetails.isEmpty) {
          errorDetails = _getWgetErrorMessage(exitCode);
        }
        throw Exception('Wget process exited with code $exitCode${errorDetails.isNotEmpty ? ': $errorDetails' : ''}');
      }
      
    } catch (e) {
      _outputController?.add('\n[ERROR] Clone failed: $e\n');
      throw Exception('Clone failed: $e');
    } finally {
      _sizeUpdateTimer?.cancel();
      await _outputController?.close();
      await _progressController?.close();
      await _statsController?.close();
      _currentProcess = null;
      _currentTask = null;
      _errorBuffer.clear();
    }
  }

  void _parseProgress(String line) {
    // Parse wget progress output
    // Example: "     50K .......... .......... .......... .......... .......... 38%  191K    1s"
    final percentMatch = RegExp(r'(\d+)%').firstMatch(line);
    if (percentMatch != null) {
      final percent = int.tryParse(percentMatch.group(1)!) ?? 0;
      _progressController?.add(percent / 100.0);
    }
  }

  Future<void> cancelCurrentClone() async {
    if (_currentProcess != null) {
      _outputController?.add('\n[INFO] Cancelling clone operation...\n');
      
      if (Platform.isWindows) {
        // On Windows, use taskkill to terminate the process tree
        await Process.run('taskkill', ['/F', '/T', '/PID', _currentProcess!.pid.toString()]);
      } else {
        // On Unix systems, send SIGTERM
        _currentProcess!.kill(ProcessSignal.sigterm);
      }
      
      _currentProcess = null;
      _outputController?.add('[INFO] Clone operation cancelled.\n');
    }
  }

  bool get isCloning => _currentProcess != null;

  void _parseDownloadInfo(String line) {
    // Parse download information from wget output
    // Example: "Length: 12345 (12K) [text/html]"
    final lengthMatch = RegExp(r'Length:\s*(\d+)\s*\(([^)]+)\)').firstMatch(line);
    if (lengthMatch != null) {
      final bytes = int.tryParse(lengthMatch.group(1)!) ?? 0;
      final humanSize = lengthMatch.group(2) ?? '';
      _statsController?.add(DownloadStats(
        totalBytes: bytes,
        downloadedBytes: 0,
        humanReadableSize: humanSize,
      ));
    }
    
    // Parse saving to message
    // Example: "Saving to: 'index.html'"
    final savingMatch = RegExp(r"Saving to: '([^']+)'").firstMatch(line);
    if (savingMatch != null) {
      final fileName = savingMatch.group(1);
      _outputController?.add('[INFO] Downloading: $fileName\n');
    }
  }

  void _startSizeMonitoring(CloneTask task) {
    _sizeUpdateTimer?.cancel();
    _sizeUpdateTimer = Timer.periodic(const Duration(seconds: 2), (_) async {
      if (_currentTask == null) return;
      
      try {
        final dir = Directory(task.downloadPath);
        if (await dir.exists()) {
          final size = await _getDirectorySize(dir);
          _currentTask!.downloadedSize = size;
          await _storageService.updateTask(_currentTask!);
          
          _statsController?.add(DownloadStats(
            totalBytes: _currentTask!.totalSize ?? 0,
            downloadedBytes: size,
            humanReadableSize: _formatBytes(size),
          ));
        }
      } catch (e) {
        debugPrint('Error monitoring size: $e');
      }
    });
  }

  Future<int> _getDirectorySize(Directory dir) async {
    int totalSize = 0;
    
    try {
      await for (final entity in dir.list(recursive: true, followLinks: false)) {
        if (entity is File) {
          totalSize += await entity.length();
        }
      }
    } catch (e) {
      debugPrint('Error calculating directory size: $e');
    }
    
    return totalSize;
  }

  String _formatBytes(int bytes) {
    if (bytes <= 0) return '0 B';
    const suffixes = ['B', 'KB', 'MB', 'GB', 'TB'];
    final i = (bytes > 0) ? (log(bytes) / log(1024)).floor() : 0;
    final size = bytes / pow(1024, i);
    return '${size.toStringAsFixed(2)} ${suffixes[i]}';
  }

  String _getWgetErrorMessage(int exitCode) {
    switch (exitCode) {
      case 1:
        return 'Generic error code';
      case 2:
        return 'Parse error (e.g., command-line option error)';
      case 3:
        return 'File I/O error';
      case 4:
        return 'Network failure';
      case 5:
        return 'SSL verification failure';
      case 6:
        return 'Username/password authentication failure';
      case 7:
        return 'Protocol errors';
      case 8:
        return 'Server issued an error response (e.g., 404 Not Found, 403 Forbidden)';
      default:
        return 'Unknown error';
    }
  }
}

class DownloadStats {
  final int totalBytes;
  final int downloadedBytes;
  final String humanReadableSize;

  DownloadStats({
    required this.totalBytes,
    required this.downloadedBytes,
    required this.humanReadableSize,
  });
}

class WgetBinaryMissingException implements Exception {
  final String message;
  WgetBinaryMissingException(this.message);
  
  @override
  String toString() => message;
}

class NoInternetException implements Exception {
  final String message;
  NoInternetException(this.message);
  
  @override
  String toString() => message;
}