import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:file_picker/file_picker.dart';
import '../../core/providers/providers.dart';
import '../../core/models/app_settings.dart' as app;
import '../../shared/themes/responsive.dart';

class SettingsScreen extends HookConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settingsAsync = ref.watch(appSettingsProvider);
    final themeMode = ref.watch(themeModeProvider);
    final platformInfo = ref.watch(platformInfoProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: settingsAsync.when(
        data: (settings) => ResponsivePadding(
          child: ListView(
            children: [
              _buildDownloadSettings(context, ref, settings),
              const SizedBox(height: 16),
              _buildAppearanceSettings(context, ref, themeMode),
              const SizedBox(height: 16),
              _buildAdvancedSettings(context, ref, settings),
              const SizedBox(height: 16),
              _buildAboutSection(context, platformInfo),
            ].animate(interval: 50.ms).fadeIn().slideY(
                  begin: 0.05,
                  end: 0,
                  curve: Curves.easeOutCubic,
                ),
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Text('Error loading settings: $error'),
        ),
      ),
    );
  }

  Widget _buildDownloadSettings(
    BuildContext context,
    WidgetRef ref,
    app.AppSettings settings,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Download Settings',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 16),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.folder),
              title: const Text('Default Download Location'),
              subtitle: Text(
                settings.defaultDownloadPath.isEmpty
                    ? 'Not set'
                    : settings.defaultDownloadPath,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () async {
                  final path = await FilePicker.platform.getDirectoryPath();
                  if (path != null) {
                    settings.defaultDownloadPath = path;
                    await ref.read(storageServiceProvider).updateSettings(settings);
                  }
                },
              ),
            ),
            const Divider(),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Deep Clone by Default'),
              subtitle: const Text('Download all linked pages recursively'),
              value: settings.deepCloneDefault,
              onChanged: (value) async {
                settings.deepCloneDefault = value;
                await ref.read(storageServiceProvider).updateSettings(settings);
              },
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Download Media Files'),
              subtitle: const Text('Include images, videos, and audio files'),
              value: settings.downloadMediaDefault,
              onChanged: (value) async {
                settings.downloadMediaDefault = value;
                await ref.read(storageServiceProvider).updateSettings(settings);
              },
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.layers),
              title: const Text('Recursion Depth'),
              subtitle: Text('Maximum depth: ${settings.recursionDepthDefault} levels'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.remove),
                    onPressed: settings.recursionDepthDefault > 1
                        ? () async {
                            settings.recursionDepthDefault--;
                            await ref
                                .read(storageServiceProvider)
                                .updateSettings(settings);
                          }
                        : null,
                  ),
                  Text(
                    '${settings.recursionDepthDefault}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  IconButton(
                    icon: const Icon(Icons.add),
                    onPressed: settings.recursionDepthDefault < 10
                        ? () async {
                            settings.recursionDepthDefault++;
                            await ref
                                .read(storageServiceProvider)
                                .updateSettings(settings);
                          }
                        : null,
                  ),
                ],
              ),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('ZIP After Download'),
              subtitle: const Text('Automatically compress downloaded sites'),
              value: settings.zipAfterDownloadDefault,
              onChanged: (value) async {
                settings.zipAfterDownloadDefault = value;
                await ref.read(storageServiceProvider).updateSettings(settings);
              },
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Auto-open After Download'),
              subtitle: const Text('Open folder when download completes'),
              value: settings.autoOpenAfterDownload,
              onChanged: (value) async {
                settings.autoOpenAfterDownload = value;
                await ref.read(storageServiceProvider).updateSettings(settings);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppearanceSettings(
    BuildContext context,
    WidgetRef ref,
    app.ThemeMode currentTheme,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Appearance',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 16),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.palette),
              title: const Text('Theme'),
              subtitle: Text(_getThemeName(currentTheme)),
              trailing: DropdownButton<app.ThemeMode>(
                value: currentTheme,
                onChanged: (value) {
                  if (value != null) {
                    ref.read(themeModeProvider.notifier).setThemeMode(value);
                  }
                },
                items: app.ThemeMode.values.map((mode) {
                  return DropdownMenuItem(
                    value: mode,
                    child: Text(_getThemeName(mode)),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdvancedSettings(
    BuildContext context,
    WidgetRef ref,
    app.AppSettings settings,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Advanced',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 16),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.terminal),
              title: const Text('Custom wget Path'),
              subtitle: Text(
                settings.customWgetPath ?? 'Using bundled wget',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (settings.customWgetPath != null)
                    IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () async {
                        settings.customWgetPath = null;
                        await ref.read(storageServiceProvider).updateSettings(settings);
                      },
                    ),
                  IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () async {
                      final result = await FilePicker.platform.pickFiles();
                      if (result != null && result.files.single.path != null) {
                        settings.customWgetPath = result.files.single.path;
                        await ref.read(storageServiceProvider).updateSettings(settings);
                      }
                    },
                  ),
                ],
              ),
            ),
            const Divider(),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.format_list_numbered),
              title: const Text('Terminal Output Lines'),
              subtitle: Text('Maximum lines: ${settings.maxTerminalLines}'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.remove),
                    onPressed: settings.maxTerminalLines > 100
                        ? () async {
                            settings.maxTerminalLines -= 100;
                            await ref
                                .read(storageServiceProvider)
                                .updateSettings(settings);
                          }
                        : null,
                  ),
                  Text(
                    '${settings.maxTerminalLines}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  IconButton(
                    icon: const Icon(Icons.add),
                    onPressed: settings.maxTerminalLines < 5000
                        ? () async {
                            settings.maxTerminalLines += 100;
                            await ref
                                .read(storageServiceProvider)
                                .updateSettings(settings);
                          }
                        : null,
                  ),
                ],
              ),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Show Terminal Timestamps'),
              subtitle: const Text('Display time for each terminal output line'),
              value: settings.showTerminalTimestamps,
              onChanged: (value) async {
                settings.showTerminalTimestamps = value;
                await ref.read(storageServiceProvider).updateSettings(settings);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAboutSection(
    BuildContext context,
    AsyncValue<Map<String, dynamic>> platformInfo,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'About',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 16),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.info),
              title: const Text('Clona'),
              subtitle: const Text('Version 1.0.0'),
            ),
            platformInfo.when(
              data: (info) => ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.devices),
                title: const Text('Platform'),
                subtitle: Text(
                  '${info['platform']} ${info['version'] ?? ''}',
                ),
              ),
              loading: () => const SizedBox.shrink(),
              error: (_, __) => const SizedBox.shrink(),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.code),
              title: const Text('Built with Flutter'),
              subtitle: const Text('Cross-platform framework'),
            ),
            const Divider(),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.description),
              title: const Text('wget License'),
              subtitle: const Text('GNU General Public License v3'),
              trailing: const Icon(Icons.open_in_new),
              onTap: () async {
                final gplPath = 'assets/bin/GPL-LICENSE.txt';
                try {
                  final gplText = await rootBundle.loadString(gplPath);
                  if (context.mounted) {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('GNU GPL v3 License'),
                        content: SizedBox(
                          width: double.maxFinite,
                          height: 400,
                          child: SingleChildScrollView(
                            child: Text(
                              gplText,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(),
                            child: const Text('Close'),
                          ),
                        ],
                      ),
                    );
                  }
                } catch (e) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Could not load GPL license text'),
                      ),
                    );
                  }
                }
              },
            ),
            const Divider(),
            Center(
              child: TextButton.icon(
                onPressed: () {
                  showLicensePage(
                    context: context,
                    applicationName: 'Clona',
                    applicationVersion: '1.0.0',
                    applicationIcon: const Icon(
                      Icons.cloud_download_rounded,
                      size: 48,
                    ),
                  );
                },
                icon: const Icon(Icons.description),
                label: const Text('View Licenses'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getThemeName(app.ThemeMode mode) {
    switch (mode) {
      case app.ThemeMode.system:
        return 'System Default';
      case app.ThemeMode.light:
        return 'Light';
      case app.ThemeMode.dark:
        return 'Dark';
    }
  }
}