import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:archive/archive_io.dart';
import '../../core/providers/providers.dart';
import '../../core/models/clone_task.dart';
import '../../shared/themes/responsive.dart';

class HistoryScreen extends HookConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(cloneTasksProvider);
    final searchController = useTextEditingController();
    final searchQuery = useState('');
    final selectedTasks = useState<Set<int>>({});
    final isSelectionMode = useState(false);

    return Scaffold(
      appBar: AppBar(
        title: isSelectionMode.value
            ? Text('${selectedTasks.value.length} selected')
            : const Text('Download History'),
        leading: isSelectionMode.value
            ? IconButton(
                icon: const Icon(Icons.close),
                onPressed: () {
                  isSelectionMode.value = false;
                  selectedTasks.value = {};
                },
              )
            : null,
        actions: [
          if (isSelectionMode.value) ...[
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: selectedTasks.value.isEmpty
                  ? null
                  : () => _deleteSelectedTasks(context, ref, selectedTasks.value),
              tooltip: 'Delete selected',
            ),
            IconButton(
              icon: const Icon(Icons.select_all),
              onPressed: () {
                tasks.whenData((taskList) {
                  selectedTasks.value = taskList.map((t) => t.id).toSet();
                });
              },
              tooltip: 'Select all',
            ),
          ] else ...[
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: () => _showSearchDialog(context, searchController, searchQuery),
              tooltip: 'Search',
            ),
            PopupMenuButton<String>(
              onSelected: (value) {
                switch (value) {
                  case 'clear_all':
                    _clearAllHistory(context, ref);
                    break;
                }
              },
              itemBuilder: (context) => [
                const PopupMenuItem(
                  value: 'clear_all',
                  child: Text('Clear All History'),
                ),
              ],
            ),
          ],
        ],
      ),
      body: tasks.when(
        data: (taskList) {
          final filteredTasks = _filterTasks(taskList, searchQuery.value);
          
          if (filteredTasks.isEmpty) {
            return _buildEmptyState(context, taskList.isEmpty);
          }

          return ResponsiveGridView(
            itemCount: filteredTasks.length,
            mobileColumns: 1,
            tabletColumns: 2,
            desktopColumns: 3,
            childAspectRatio: Responsive.getValue(
              context,
              mobile: 2.5,
              tablet: 2.0,
              desktop: 1.8,
            ),
            itemBuilder: (context, index) {
              final task = filteredTasks[index];
              return _buildTaskCard(
                context,
                ref,
                task,
                isSelectionMode,
                selectedTasks,
              ).animate().fadeIn(delay: (index * 50).ms).slideY(
                    begin: 0.1,
                    end: 0,
                    curve: Curves.easeOutCubic,
                  );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Text('Error loading history: $error'),
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, bool isEmpty) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            isEmpty ? Icons.history : Icons.search_off,
            size: 80,
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.3),
          ),
          const SizedBox(height: 16),
          Text(
            isEmpty ? 'No downloads yet' : 'No results found',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
                ),
          ),
          const SizedBox(height: 8),
          Text(
            isEmpty
                ? 'Start cloning websites from the home screen'
                : 'Try adjusting your search query',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.4),
                ),
          ),
          if (isEmpty) ...[
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () => context.go('/'),
              icon: const Icon(Icons.add),
              label: const Text('Clone Website'),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTaskCard(
    BuildContext context,
    WidgetRef ref,
    CloneTask task,
    ValueNotifier<bool> isSelectionMode,
    ValueNotifier<Set<int>> selectedTasks,
  ) {
    final isSelected = selectedTasks.value.contains(task.id);
    final dateFormat = DateFormat('MMM d, y • h:mm a');

    return Card(
      elevation: isSelected ? 8 : null,
      color: isSelected
          ? Theme.of(context).colorScheme.primaryContainer.withOpacity(0.3)
          : null,
      child: InkWell(
        onTap: () {
          if (isSelectionMode.value) {
            if (isSelected) {
              selectedTasks.value = {...selectedTasks.value}..remove(task.id);
            } else {
              selectedTasks.value = {...selectedTasks.value}..add(task.id);
            }
          } else {
            _showTaskOptionsDialog(context, ref, task);
          }
        },
        onLongPress: () {
          isSelectionMode.value = true;
          selectedTasks.value = {task.id};
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _buildStatusIcon(task.status),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          Uri.parse(task.url).host,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          task.url,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                              ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  if (isSelectionMode.value)
                    Checkbox(
                      value: isSelected,
                      onChanged: (value) {
                        if (value ?? false) {
                          selectedTasks.value = {...selectedTasks.value}..add(task.id);
                        } else {
                          selectedTasks.value = {...selectedTasks.value}..remove(task.id);
                        }
                      },
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(
                    Icons.folder_outlined,
                    size: 16,
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      task.downloadPath.split('/').last,
                      style: Theme.of(context).textTheme.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(
                    Icons.schedule,
                    size: 16,
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    dateFormat.format(task.createdAt),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
              if (task.status == CloneStatus.completed && task.completedAt != null) ...[
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      Icons.timer,
                      size: 16,
                      color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      _formatDuration(task.completedAt!.difference(task.createdAt)),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ],
              if (task.errorMessage != null) ...[
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.errorContainer,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    task.errorMessage!,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onErrorContainer,
                        ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusIcon(CloneStatus status) {
    IconData icon;
    Color color;

    switch (status) {
      case CloneStatus.pending:
        icon = Icons.schedule;
        color = Colors.orange;
        break;
      case CloneStatus.downloading:
        icon = Icons.download;
        color = Colors.blue;
        break;
      case CloneStatus.completed:
        icon = Icons.check_circle;
        color = Colors.green;
        break;
      case CloneStatus.failed:
        icon = Icons.error;
        color = Colors.red;
        break;
      case CloneStatus.cancelled:
        icon = Icons.cancel;
        color = Colors.grey;
        break;
    }

    return Icon(icon, color: color, size: 24);
  }

  String _formatDuration(Duration duration) {
    if (duration.inHours > 0) {
      return '${duration.inHours}h ${duration.inMinutes.remainder(60)}m';
    } else if (duration.inMinutes > 0) {
      return '${duration.inMinutes}m ${duration.inSeconds.remainder(60)}s';
    } else {
      return '${duration.inSeconds}s';
    }
  }

  List<CloneTask> _filterTasks(List<CloneTask> tasks, String query) {
    if (query.isEmpty) return tasks;
    
    final lowerQuery = query.toLowerCase();
    return tasks.where((task) {
      return task.url.toLowerCase().contains(lowerQuery) ||
          task.downloadPath.toLowerCase().contains(lowerQuery);
    }).toList();
  }

  void _showSearchDialog(
    BuildContext context,
    TextEditingController controller,
    ValueNotifier<String> searchQuery,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Search History'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Search by URL or path...',
            prefixIcon: Icon(Icons.search),
          ),
          onChanged: (value) => searchQuery.value = value,
        ),
        actions: [
          TextButton(
            onPressed: () {
              controller.clear();
              searchQuery.value = '';
              Navigator.of(context).pop();
            },
            child: const Text('Clear'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  void _showTaskOptionsDialog(BuildContext context, WidgetRef ref, CloneTask task) {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (task.status == CloneStatus.completed) ...[
              ListTile(
                leading: const Icon(Icons.folder_open),
                title: const Text('Open Folder'),
                onTap: () async {
                  Navigator.of(context).pop();
                  await _openFolder(task.downloadPath);
                },
              ),
              ListTile(
                leading: const Icon(Icons.compress),
                title: const Text('Create ZIP'),
                onTap: () async {
                  Navigator.of(context).pop();
                  await _createZip(context, task);
                },
              ),
              ListTile(
                leading: const Icon(Icons.language),
                title: const Text('Open in Browser'),
                onTap: () async {
                  Navigator.of(context).pop();
                  await _openInBrowser(context, task);
                },
              ),
            ],
            ListTile(
              leading: const Icon(Icons.refresh),
              title: const Text('Re-download'),
              onTap: () {
                Navigator.of(context).pop();
                context.go('/clone/${task.id}');
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete, color: Colors.red),
              title: const Text('Delete', style: TextStyle(color: Colors.red)),
              onTap: () async {
                Navigator.of(context).pop();
                await _deleteTask(context, ref, task);
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _openFolder(String path) async {
    final uri = Uri.file(path);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Future<void> _openInBrowser(BuildContext context, CloneTask task) async {
    try {
      // Look for index.html in the download directory
      final indexFile = File('${task.downloadPath}/index.html');
      if (await indexFile.exists()) {
        final uri = Uri.file(indexFile.path);
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri);
        } else {
          throw 'Could not launch browser';
        }
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('No index.html found in the downloaded site')),
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to open in browser: $e')),
        );
      }
    }
  }

  Future<void> _createZip(BuildContext context, CloneTask task) async {
    try {
      final sourceDir = Directory(task.downloadPath);
      if (!await sourceDir.exists()) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Source folder not found')),
          );
        }
        return;
      }

      final zipPath = '${task.downloadPath}.zip';
      final encoder = ZipFileEncoder();
      encoder.create(zipPath);
      await encoder.addDirectory(sourceDir);
      encoder.close();

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('ZIP created: ${zipPath.split('/').last}'),
            action: SnackBarAction(
              label: 'Open',
              onPressed: () => _openFolder(zipPath),
            ),
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to create ZIP: $e')),
        );
      }
    }
  }

  Future<void> _deleteTask(BuildContext context, WidgetRef ref, CloneTask task) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Download?'),
        content: const Text(
          'This will remove the download from history. The files will remain on your device.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed ?? false) {
      final storage = ref.read(storageServiceProvider);
      await storage.deleteTask(task.id);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Download removed from history')),
        );
      }
    }
  }

  Future<void> _deleteSelectedTasks(
    BuildContext context,
    WidgetRef ref,
    Set<int> taskIds,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete ${taskIds.length} items?'),
        content: const Text(
          'This will remove the selected downloads from history. The files will remain on your device.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed ?? false) {
      final storage = ref.read(storageServiceProvider);
      for (final id in taskIds) {
        await storage.deleteTask(id);
      }
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${taskIds.length} items removed from history')),
        );
      }
    }
  }

  Future<void> _clearAllHistory(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear All History?'),
        content: const Text(
          'This will remove all downloads from history. The files will remain on your device.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Clear All'),
          ),
        ],
      ),
    );

    if (confirmed ?? false) {
      final storage = ref.read(storageServiceProvider);
      await storage.deleteAllTasks();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('History cleared')),
        );
      }
    }
  }
}