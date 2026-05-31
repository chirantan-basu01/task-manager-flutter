import 'package:assignment_app_arukus/enums/sync_status.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/task.dart';

class HiveService {
  static const String _boxName = 'tasks';
  late Box<Task> _taskBox;

  Future<void> init() async{
    await Hive.initFlutter();
    Hive.registerAdapter(TaskAdapter());
    _taskBox = await Hive.openBox<Task>(_boxName);
  }


  List<Task> getAllTasks(){
    return _taskBox.values.toList()
        ..sort((a,b) => b.createdAt.compareTo(a.createdAt));
  }

  Future<void> addTask(Task task) async{
    await _taskBox.put(task.id, task);
  }

  Future<void> updateTask(Task task) async{
    await _taskBox.put(task.id, task);
  }

  Future<void> deleteTASK(String id) async{
    await _taskBox.delete(id);
  }
  
  Task? getTask(String id) {
    return _taskBox.get(id);
  }
  
  List<Task> getPendingSyncTasks(){
    return _taskBox.values
        .where((task)=> task.syncStatus == SyncStatus.peding
        || task.syncStatus == SyncStatus.failed)
        .toList();
  }

  Future<void> updateSyncStatus(String? id, SyncStatus status) async{
    final task = _taskBox.get(id);
    if(task!= null) {
      task.syncStatusIndex= status.index;
      await task.save();
    }
  }
}