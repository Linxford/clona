import 'package:isar/isar.dart';

part 'clone_task.g.dart';

@collection
class CloneTask {
  Id id = Isar.autoIncrement;
  
  late String url;
  late String downloadPath;
  DateTime createdAt = DateTime.now();
  DateTime? completedAt;
  
  @enumerated
  CloneStatus status = CloneStatus.pending;
  
  String? errorMessage;
  double progress = 0.0;
  int? totalSize;
  int? downloadedSize;
  
  // Wget options
  bool deepClone = true;
  bool downloadMedia = true;
  int recursionDepth = 5;
  bool zipAfterDownload = false;
  
  CloneTask({
    required this.url,
    required this.downloadPath,
  });
}

enum CloneStatus {
  pending,
  downloading,
  completed,
  failed,
  cancelled,
}