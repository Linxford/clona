import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:path_provider/path_provider.dart';

class PlatformService {
  static final PlatformService _instance = PlatformService._internal();
  factory PlatformService() => _instance;
  PlatformService._internal();

  final DeviceInfoPlugin _deviceInfo = DeviceInfoPlugin();

  bool get isDesktop => Platform.isWindows || Platform.isMacOS || Platform.isLinux;
  bool get isMobile => Platform.isAndroid || Platform.isIOS;
  bool get isWindows => Platform.isWindows;
  bool get isMacOS => Platform.isMacOS;
  bool get isLinux => Platform.isLinux;
  bool get isAndroid => Platform.isAndroid;
  bool get isIOS => Platform.isIOS;

  Future<String> getDefaultDownloadPath() async {
    if (isDesktop) {
      final downloadsDir = await getDownloadsDirectory();
      if (downloadsDir != null) {
        final clonaDir = Directory('${downloadsDir.path}/Clona');
        if (!await clonaDir.exists()) {
          await clonaDir.create(recursive: true);
        }
        return clonaDir.path;
      }
    }
    
    // Fallback for mobile or if downloads directory is not available
    final appDir = await getApplicationDocumentsDirectory();
    final clonaDir = Directory('${appDir.path}/Clona');
    if (!await clonaDir.exists()) {
      await clonaDir.create(recursive: true);
    }
    return clonaDir.path;
  }

  String getWgetBinaryPath() {
    if (!isDesktop) {
      throw UnsupportedError('Wget is only supported on desktop platforms');
    }
    
    if (isWindows) {
      return 'assets/bin/win/wget.exe';
    } else if (isMacOS) {
      return 'assets/bin/mac/wget';
    } else if (isLinux) {
      return 'assets/bin/linux/wget';
    }
    
    throw UnsupportedError('Unsupported platform');
  }

  Future<Map<String, dynamic>> getDeviceInfo() async {
    try {
      if (isAndroid) {
        final androidInfo = await _deviceInfo.androidInfo;
        return {
          'platform': 'Android',
          'version': androidInfo.version.release,
          'model': androidInfo.model,
          'manufacturer': androidInfo.manufacturer,
        };
      } else if (isIOS) {
        final iosInfo = await _deviceInfo.iosInfo;
        return {
          'platform': 'iOS',
          'version': iosInfo.systemVersion,
          'model': iosInfo.model,
          'name': iosInfo.name,
        };
      } else if (isWindows) {
        final windowsInfo = await _deviceInfo.windowsInfo;
        return {
          'platform': 'Windows',
          'version': windowsInfo.productName,
          'buildNumber': windowsInfo.buildNumber.toString(),
        };
      } else if (isMacOS) {
        final macInfo = await _deviceInfo.macOsInfo;
        return {
          'platform': 'macOS',
          'version': macInfo.osRelease,
          'model': macInfo.model,
        };
      } else if (isLinux) {
        final linuxInfo = await _deviceInfo.linuxInfo;
        return {
          'platform': 'Linux',
          'name': linuxInfo.name,
          'version': linuxInfo.version,
        };
      }
    } catch (e) {
      debugPrint('Error getting device info: $e');
    }
    
    return {'platform': 'Unknown'};
  }
}