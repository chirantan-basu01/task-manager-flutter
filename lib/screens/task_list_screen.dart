import 'package:assignment_app_arukus/screens/task_form_screen.dart';
import 'package:flutter/material.dart';

import '../models/task.dart';
import '../repositories/task_repository.dart';
import '../services/sync_service.dart';
import '../widgets/connectivity_toggle.dart';
import '../widgets/empty_state.dart';
import '../widgets/task_card.dart';

class TaskListScreen extends StatefulWidget {
  final TaskRepository repository;
  final SyncService syncService;

  const TaskListScreen({
    super.key,
    required this.repository,
    required this.syncService,
  });

  @override
  _TaskListScreenState createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  List<Task> _tasks = [];
  bool _isOnline = true;
  bool _isSyncing = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _loadTasks();
  }

  void _loadTasks() {
    setState(() {
      _tasks = widget.repository.getAllTasks();
    });
  }

  Future<void> _toggleOnlineMode(bool value) async {
    setState(() => _isOnline = value);
    widget.repository.isOnline = value;
    if (value) {
      setState(() => _isSyncing = true);
      await widget.syncService.syncPendingTasks();
      _loadTasks();
      setState(() => _isSyncing = false);
    }
  }

  Future<void> onRefresh() async {
    if (_isOnline) {
      setState(() => _isSyncing = true);
      await widget.syncService.syncPendingTasks();
      setState(() => _isSyncing = false);
    }
    _loadTasks();
  }

  Future<void> _addTask() async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => TaskFormScreen(repository: widget.repository),
      ),
    );

    if (result == true) _loadTasks();
  }

  Future<void> _editTask(Task task) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) =>
            TaskFormScreen(task: task, repository: widget.repository),
      ),
    );

    if (result == true) _loadTasks();
  }

  Future<void> _toggleTaskStatus(Task task) async {
    await widget.repository.toggleTaskStatus(task);
    _loadTasks();
  }

  Future<void> _deleteTask(Task task) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Task'),
        content: Text('Are you sure you want to delete "${task.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('Delete'),
          ),
        ],
      ),
    );

    if(confirmed == true){
      await widget.repository.deleteTask(task.id);
      _loadTasks();
    }
  }

  Future<void> _retrySync(Task task) async {
    if(!_isOnline){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Cannot sync while Offline')),
      );
      return;
    }
    await widget.syncService.retryFailedTask(task.id);
    _loadTasks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Smart Task Manager'),
        actions: [
          if (_isSyncing)
            Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: Center(
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ConnectivityToggle(isOnline: _isOnline, onChanged: _toggleOnlineMode),
        ],
      ),
      body: _tasks.isEmpty
        ? EmptyState()
          : RefreshIndicator(
          onRefresh: onRefresh,
        child: ListView.builder(
          itemCount: _tasks.length,
            itemBuilder: (context, index) {
            final task = _tasks[index];
            return TaskCard(
              task: task,
              onTap: () => _editTask(task),
              onStatusToggle: () => _toggleTaskStatus(task),
              onDelete: ()=> _deleteTask(task),
              onRetrySync: () => _retrySync(task),
            );
            },
        ),
      ),
      floatingActionButton: FloatingActionButton(onPressed: _addTask,
      child: Icon(Icons.add),
      ),
    );
  }
}
