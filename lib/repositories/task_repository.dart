import 'package:assignment_app_arukus/enums/sync_status.dart';
import 'package:assignment_app_arukus/models/task.dart';
import 'package:assignment_app_arukus/services/hive_service.dart';

import '../models/task.dart';
import '../services/fake_api_service.dart';

class TaskRepository {
  final HiveService _hiveService;
  final FakeApiService _fakeApiService;
  bool isOnline = true;

  TaskRepository(this._hiveService, this._fakeApiService);

  List<Task> getAllTasks() => _hiveService.getAllTasks();
  Task? getTask(String id) => _hiveService.getTask(id);

  Future<void> addTask(Task task) async {
    task.syncStatusIndex = SyncStatus.peding.index;
    await _hiveService.addTask(task);

    if (isOnline) {
      await _trySyncCreate(task);
    }
  }

  Future<void> updateTask(Task task) async {
    task.syncStatusIndex = SyncStatus.peding.index;
    await _hiveService.updateTask(task);

    if (isOnline) {
      await _trySyncCreate(task);
    }
  }

  Future<void> deleteTask(String id) async {
    if (isOnline) {
      try {
        await _fakeApiService.deleteTask(id);
      } catch (e) {
        //Log the error
      }
    }
    await _hiveService.deleteTASK(id);
  }

  Future<void> toggleTaskStatus(Task task) async {
    final newStatusIndex = task.statusIndex == 0 ? 1 : 0;
    task.statusIndex = newStatusIndex;
    task.syncStatusIndex = SyncStatus.peding.index;
    await _hiveService.updateTask(task);

    if (isOnline) {
      await _trySyncCreate(task);
    }
  }

  Future<void> _trySyncCreate(Task task) async {
    try {
      await _fakeApiService.createTask(task);
      await _hiveService.updateSyncStatus(task.id, SyncStatus.synced);
    } catch (e) {
      await _hiveService.updateSyncStatus(task.id, SyncStatus.failed);
    }
  }

  Future<void> _trySyncUpdate(Task task) async {
    try {
      await _fakeApiService.updateTask(task);
      await _hiveService.updateSyncStatus(task.id, SyncStatus.synced);
    } catch (e) {
      await _hiveService.updateSyncStatus(task.id, SyncStatus.failed);
    }
  }

  Future<void> retrySyncTask(String taskId) async {
    final task = _hiveService.getTask(taskId);
    if(task != null && isOnline) {
      await _trySyncUpdate(task);
    }
  }
}
