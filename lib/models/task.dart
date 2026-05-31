import 'package:assignment_app_arukus/enums/sync_status.dart';
import 'package:assignment_app_arukus/enums/task_status.dart';
import 'package:hive/hive.dart';

part 'task.g.dart';

@HiveType(typeId: 0)
class Task extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String? description;

  @HiveField(3)
  int statusIndex;

  @HiveField(4)
  DateTime createdAt;

  @HiveField(5)
  int syncStatusIndex;

  Task({
    required this.id,
    required this.title,
    this.description,
    required this.statusIndex,
    required this.createdAt,
    required this.syncStatusIndex,
  });


  TaskStatus get status => TaskStatus.values[statusIndex];
  set status(TaskStatus value) => statusIndex = value.index;

  SyncStatus get syncStatus => SyncStatus.values[syncStatusIndex];
  set syncStatus(SyncStatus value) => syncStatusIndex = value.index;

  Task copyWith({
    String? id,
    String? title,
    String? description,
    int? statusIndex,
    DateTime? createdAt,
    int? syncStatusIndex,
  }){
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      statusIndex: statusIndex ?? this.statusIndex,
      createdAt: createdAt ?? this.createdAt,
      syncStatusIndex: syncStatusIndex ?? this.syncStatusIndex,
    );
  }
}