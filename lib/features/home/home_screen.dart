import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:file_picker/file_picker.dart';
import 'package:go_router/go_router.dart';
import '../../core/providers/providers.dart';
import '../../core/models/clone_task.dart';
import '../../core/services/platform_service.dart';
import '../../shared/themes/responsive.dart';

class HomeScreen extends HookConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final urlController = useTextEditingController();
    final downloadPathController = useTextEditingController();
    final isLoading = useState(false);
    final platformService = ref.watch(platformServiceProvider);
    final wgetAvailable = ref.watch(wgetAvailableProvider);
    final defaultPath = ref.watch(defaultDownloadPathProvider);

    useEffect(() {
      if (defaultPath.hasValue) {
        downloadPathController.text = defaultPath.value!;
      }
      return null;
    }, [defaultPath]);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Clona'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () => context.go('/history'),
            tooltip: 'History',
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => context.go('/settings'),
            tooltip: 'Settings',
          ),
        ],
      ),
      body: ResponsivePadding(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildHeader(context, platformService),
                  const SizedBox(height: 32),
                  _buildUrlInput(urlController),
                  const SizedBox(height: 24),
                  _buildPathInput(context, downloadPathController),
                  const SizedBox(height: 32),
                  _buildStartButton(
                    context,
                    ref,
                    urlController,
                    downloadPathController,
                    isLoading,
                    wgetAvailable,
                    platformService,
                  ),
                  const SizedBox(height: 24),
                  _buildInfoCards(context, ref),
                ].animate(interval: 50.ms).fadeIn(duration: 300.ms).slideY(
                      begin: 0.1,
                      end: 0,
                      curve: Curves.easeOutCubic,
                    ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, PlatformService platformService) {
    return Column(
      children: [
        Icon(
          Icons.cloud_download_rounded,
          size: 80,
          color: Theme.of(context).colorScheme.primary,
        ).animate(onPlay: (controller) => controller.repeat())
            .shimmer(duration: 2.seconds, color: Theme.of(context).colorScheme.primary.withOpacity(0.3)),
        const SizedBox(height: 16),
        Text(
          'Clone Any Website',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          platformService.isDesktop
              ? 'Enter a URL to download an entire website offline'
              : 'Website cloning is available on desktop platforms only',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Theme.of(context).textTheme.bodySmall?.color,
              ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildUrlInput(TextEditingController controller) {
    return TextFormField(
      controller: controller,
      decoration: const InputDecoration(
        labelText: 'Website URL',
        hintText: 'https://example.com',
        prefixIcon: Icon(Icons.link),
      ),
      keyboardType: TextInputType.url,
      textInputAction: TextInputAction.next,
    );
  }

  Widget _buildPathInput(BuildContext context, TextEditingController controller) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: 'Download Location',
        hintText: 'Click to select folder',
        helperText: 'Choose where to save the cloned website',
        prefixIcon: const Icon(Icons.folder),
        suffixIcon: IconButton(
          icon: const Icon(Icons.folder_open),
          tooltip: 'Browse folders',
          onPressed: () async {
            final path = await FilePicker.platform.getDirectoryPath();
            if (path != null) {
              controller.text = path;
            }
          },
        ),
      ),
      readOnly: true,
      onTap: () async {
        final path = await FilePicker.platform.getDirectoryPath();
        if (path != null) {
          controller.text = path;
        }
      },
    );
  }

  Widget _buildStartButton(
    BuildContext context,
    WidgetRef ref,
    TextEditingController urlController,
    TextEditingController pathController,
    ValueNotifier<bool> isLoading,
    AsyncValue<bool> wgetAvailable,
    PlatformService platformService,
  ) {
    if (!platformService.isDesktop) {
      return Card(
        color: Theme.of(context).colorScheme.errorContainer,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(
                Icons.info_outline,
                color: Theme.of(context).colorScheme.onErrorContainer,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  'Website cloning is only available on Windows, macOS, and Linux',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onErrorContainer,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (!wgetAvailable.hasValue) {
      return const Center(child: CircularProgressIndicator());
    }

    if (wgetAvailable.hasError) {
      return Card(
        color: Theme.of(context).colorScheme.errorContainer,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  Icon(
                    Icons.error_outline,
                    color: Theme.of(context).colorScheme.onErrorContainer,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      'wget binary not found',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onErrorContainer,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                wgetAvailable.error.toString(),
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onErrorContainer,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () => context.go('/settings'),
                child: const Text('Configure wget in Settings'),
              ),
            ],
          ),
        ),
      );
    }

    return SizedBox(
      height: 56,
      child: ElevatedButton.icon(
        onPressed: isLoading.value || !wgetAvailable.value!
            ? null
            : () async {
                // Validate URL
                final url = urlController.text.trim();
                if (url.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please enter a URL')),
                  );
                  return;
                }

                // Basic URL validation
                if (!_isValidUrl(url)) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please enter a valid URL (e.g., https://example.com)')),
                  );
                  return;
                }

                // Validate download path
                final downloadPath = pathController.text.trim();
                if (downloadPath.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please select a download location')),
                  );
                  return;
                }

                isLoading.value = true;
                try {
                  // Check internet connectivity first
                  final wgetService = ref.read(wgetServiceProvider);
                  final hasInternet = await wgetService.hasInternetConnection();
                  
                  if (!hasInternet) {
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('No internet connection. Please check your network settings.'),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                    return;
                  }

                  // Create clone task
                  final task = CloneTask(
                    url: url,
                    downloadPath: downloadPath,
                  );

                  // Save task
                  final storage = ref.read(storageServiceProvider);
                  final taskId = await storage.saveTask(task);
                  task.id = taskId;

                  // Navigate to cloning screen
                  if (context.mounted) {
                    context.go('/clone/$taskId');
                  }
                } catch (e) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Error: $e')),
                    );
                  }
                } finally {
                  isLoading.value = false;
                }
              },
        icon: isLoading.value
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Icon(Icons.download),
        label: Text(isLoading.value ? 'Starting...' : 'Start Clone'),
        style: ElevatedButton.styleFrom(
          backgroundColor: Theme.of(context).colorScheme.primary,
          foregroundColor: Theme.of(context).colorScheme.onPrimary,
        ),
      ),
    );
  }

  Widget _buildInfoCards(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(cloneTasksProvider);

    return Column(
      children: [
        Card(
          child: ListTile(
            leading: const Icon(Icons.check_circle_outline),
            title: const Text('Features'),
            subtitle: const Text('Recursive download, media files, offline browsing'),
            trailing: IconButton(
              icon: const Icon(Icons.info_outline),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Clona Features'),
                    content: const Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('• Download entire websites for offline viewing'),
                        Text('• Preserve site structure and links'),
                        Text('• Download images, CSS, and JavaScript'),
                        Text('• Configurable recursion depth'),
                        Text('• Zip downloads for easy sharing'),
                      ],
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Close'),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 8),
        Card(
          child: ListTile(
            leading: const Icon(Icons.history),
            title: const Text('Recent Downloads'),
            subtitle: tasks.when(
              data: (taskList) => Text('${taskList.length} sites cloned'),
              loading: () => const Text('Loading...'),
              error: (_, __) => const Text('Error loading history'),
            ),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () => context.go('/history'),
          ),
        ),
      ],
    );
  }

  bool _isValidUrl(String url) {
    try {
      final uri = Uri.parse(url);
      return uri.hasScheme && (uri.scheme == 'http' || uri.scheme == 'https') && uri.host.isNotEmpty;
    } catch (e) {
      return false;
    }
  }
}