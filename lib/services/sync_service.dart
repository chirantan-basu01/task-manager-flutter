import 'package:assignment_app_arukus/enums/sync_status.dart';
import 'package:assignment_app_arukus/services/hive_service.dart';

import 'fake_api_service.dart';

class SyncService {
  final HiveService _hiveService;
  final FakeApiService _fakeApiService;

  SyncService(this._hiveService, this._fakeApiService);

  Future<void> syncPendingTasks() async {
    final pendingTasks = _hiveService.getPendingSyncTasks();

    for (final task in pendingTasks) {
      try {
        await _fakeApiService.updateTask(task);
        await _hiveService.updateSyncStatus(task.id, SyncStatus.synced);
      } catch (e) {
        await _hiveService.updateSyncStatus(task.id, SyncStatus.failed);
      }
    }
  }

  Future<bool> retryFailedTask(String taskId) async {
    final task = _hiveService.getTask(taskId);
    if(task == null) return false;

    try{
      await _fakeApiService.updateTask(task);
      await _hiveService.updateSyncStatus(taskId,SyncStatus.synced);
      return true;
    }
    catch(e){
      await _hiveService.updateSyncStatus(taskId, SyncStatus.failed);
      return false;
    }
  }
}
