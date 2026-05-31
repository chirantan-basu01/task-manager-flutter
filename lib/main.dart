import 'dart:async';

import 'package:assignment_app_arukus/models/task.dart';
import 'package:assignment_app_arukus/repositories/task_repository.dart';
import 'package:assignment_app_arukus/screens/task_list_screen.dart';
import 'package:assignment_app_arukus/services/fake_api_service.dart';
import 'package:assignment_app_arukus/services/hive_service.dart';
import 'package:assignment_app_arukus/services/sync_service.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final hiveService = HiveService();
  await hiveService.init();

  final fakeApiService = FakeApiService();
  final taskRepository = TaskRepository(hiveService, fakeApiService);
  final syncService = SyncService(hiveService, fakeApiService);

  runApp(MyApp(repository: taskRepository, syncService: syncService));
}

class MyApp extends StatelessWidget {
  final TaskRepository repository;
  final SyncService syncService;

  MyApp({super.key, required this.repository, required this.syncService});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Task Manager',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: TaskListScreen(repository: repository, syncService: syncService),
    );
  }
}
