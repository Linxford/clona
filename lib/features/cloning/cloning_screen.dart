import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../core/providers/providers.dart';
import '../../core/models/clone_task.dart';
import '../../core/services/wget_service.dart';
import '../../shared/themes/responsive.dart';

class CloningScreen extends HookConsumerWidget {
  final int taskId;

  const CloningScreen({super.key, required this.taskId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scrollController = useScrollController();
    final storage = ref.watch(storageServiceProvider);
    final wgetService = ref.watch(wgetServiceProvider);
    final outputNotifier = ref.watch(cloneOutputProvider.notifier);
    final output = ref.watch(cloneOutputProvider);
    final currentTask = ref.watch(currentCloneTaskProvider);
    final isCloning = useState(false);
    final progress = useState(0.0);
    final downloadStats = useState<DownloadStats?>(null);

    useEffect(() {
      Future<void> startCloning() async {
        final task = await storage.getTask(taskId);
        if (task == null) {
          context.go('/');
          return;
        }

        ref.read(currentCloneTaskProvider.notifier).setTask(task);
        outputNotifier.clearOutput();
        isCloning.value = true;

        try {
          // Update task status
          task.status = CloneStatus.downloading;
          await storage.updateTask(task);

          // Subscribe to output stream
          final outputSubscription = wgetService.outputStream.listen((line) {
            outputNotifier.addOutput(line);
            // Auto-scroll to bottom
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (scrollController.hasClients) {
                scrollController.animateTo(
                  scrollController.position.maxScrollExtent,
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeOut,
                );
              }
            });
          });

          // Subscribe to progress stream
          final progressSubscription = wgetService.progressStream.listen((value) {
            progress.value = value;
            ref.read(currentCloneTaskProvider.notifier).updateProgress(value);
          });

          // Subscribe to stats stream
          final statsSubscription = wgetService.statsStream.listen((stats) {
            downloadStats.value = stats;
          });

          // Start cloning
          await wgetService.startClone(task);

          // Update task on completion
          task.status = CloneStatus.completed;
          task.completedAt = DateTime.now();
          task.progress = 1.0;
          await storage.updateTask(task);

          // Show success dialog
          if (context.mounted) {
            _showCompletionDialog(context, true);
          }

          // Cleanup subscriptions
          await outputSubscription.cancel();
          await progressSubscription.cancel();
          await statsSubscription.cancel();
        } catch (e) {
          // Update task on error
          task.status = CloneStatus.failed;
          task.errorMessage = e.toString();
          await storage.updateTask(task);

          if (context.mounted) {
            _showCompletionDialog(context, false, error: e.toString());
          }
        } finally {
          isCloning.value = false;
        }
      }

      startCloning();
      return null;
    }, []);

    return WillPopScope(
      onWillPop: () async {
        if (isCloning.value) {
          final shouldCancel = await _showCancelDialog(context);
          if (shouldCancel) {
            await wgetService.cancelCurrentClone();
            if (currentTask != null) {
              currentTask.status = CloneStatus.cancelled;
              await storage.updateTask(currentTask);
            }
          }
          return shouldCancel;
        }
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Cloning Website'),
          actions: [
            if (isCloning.value)
              TextButton.icon(
                onPressed: () async {
                  final shouldCancel = await _showCancelDialog(context);
                  if (shouldCancel) {
                    await wgetService.cancelCurrentClone();
                    if (currentTask != null) {
                      currentTask.status = CloneStatus.cancelled;
                      await storage.updateTask(currentTask);
                    }
                    if (context.mounted) {
                      context.go('/');
                    }
                  }
                },
                icon: const Icon(Icons.cancel),
                label: const Text('Cancel'),
                style: TextButton.styleFrom(
                  foregroundColor: Theme.of(context).colorScheme.error,
                ),
              ),
          ],
        ),
        body: ResponsivePadding(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildProgressCard(context, currentTask, progress.value, isCloning.value, downloadStats.value),
              const SizedBox(height: 16),
              _buildTerminalOutput(context, output, scrollController),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressCard(
    BuildContext context,
    CloneTask? task,
    double progress,
    bool isCloning,
    DownloadStats? stats,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.link,
                  size: 20,
                  color: Theme.of(context).textTheme.bodySmall?.color,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    task?.url ?? 'Unknown URL',
                    style: Theme.of(context).textTheme.bodyMedium,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(
                  Icons.folder,
                  size: 20,
                  color: Theme.of(context).textTheme.bodySmall?.color,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    task?.downloadPath ?? 'Unknown Path',
                    style: Theme.of(context).textTheme.bodySmall,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _getStatusText(task?.status ?? CloneStatus.pending),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    Row(
                      children: [
                        Text(
                          '${(progress * 100).toInt()}%',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                        if (stats != null) ...[
                          const SizedBox(width: 8),
                          Text(
                            '(${stats.humanReadableSize})',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: isCloning ? (progress > 0 ? progress : null) : 1.0,
                    minHeight: 8,
                    backgroundColor: Theme.of(context).colorScheme.surfaceVariant,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ).animate().fadeIn().slideY(begin: -0.1, end: 0);
  }

  Widget _buildTerminalOutput(
    BuildContext context,
    List<String> output,
    ScrollController scrollController,
  ) {
    return Expanded(
      child: Card(
        color: Theme.of(context).brightness == Brightness.light
            ? Colors.grey.shade900
            : Colors.black,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Theme.of(context).brightness == Brightness.light
                    ? Colors.grey.shade800
                    : Colors.grey.shade900,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.terminal,
                    size: 20,
                    color: Colors.white70,
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Terminal Output',
                    style: TextStyle(
                      color: Colors.white70,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.copy, size: 18),
                    color: Colors.white70,
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: output.join()));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Output copied to clipboard')),
                      );
                    },
                    tooltip: 'Copy output',
                  ),
                ],
              ),
            ),
            Expanded(
              child: Scrollbar(
                controller: scrollController,
                child: ListView.builder(
                  controller: scrollController,
                  padding: const EdgeInsets.all(12),
                  itemCount: output.length,
                  itemBuilder: (context, index) {
                    return Text(
                      output[index],
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 13,
                        color: Colors.white,
                        height: 1.4,
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1, end: 0);
  }

  String _getStatusText(CloneStatus status) {
    switch (status) {
      case CloneStatus.pending:
        return 'Preparing...';
      case CloneStatus.downloading:
        return 'Downloading...';
      case CloneStatus.completed:
        return 'Completed';
      case CloneStatus.failed:
        return 'Failed';
      case CloneStatus.cancelled:
        return 'Cancelled';
    }
  }

  Future<bool> _showCancelDialog(BuildContext context) async {
    return await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Cancel Download?'),
            content: const Text(
              'Are you sure you want to cancel the current download? This action cannot be undone.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('Continue Download'),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(true),
                style: TextButton.styleFrom(
                  foregroundColor: Theme.of(context).colorScheme.error,
                ),
                child: const Text('Cancel'),
              ),
            ],
          ),
        ) ??
        false;
  }

  void _showCompletionDialog(BuildContext context, bool success, {String? error}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        icon: Icon(
          success ? Icons.check_circle : Icons.error,
          size: 48,
          color: success ? Colors.green : Theme.of(context).colorScheme.error,
        ),
        title: Text(success ? 'Download Complete!' : 'Download Failed'),
        content: success
            ? const Text('The website has been successfully cloned to your device.')
            : Text(error ?? 'An error occurred during the download.'),
        actions: [
          if (success)
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                context.go('/history');
              },
              child: const Text('View History'),
            ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              context.go('/');
            },
            child: const Text('Back to Home'),
          ),
        ],
      ),
    );
  }
}