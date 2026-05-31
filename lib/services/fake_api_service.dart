
import 'dart:math';

import '../models/task.dart';

class FakeApiService {
  final _random = Random();

  Future<void> _simulateDelay() async{
    await Future.delayed(Duration(milliseconds: 300 + _random.nextInt(500)),
    );
  }

  bool _shouldFail() => _random.nextDouble() <0.2;
  //20% time

  Future<bool> createTask(Task task) async{
    await _simulateDelay();
    if(_shouldFail()){
      throw Exception('api error: Failed to create task');
    }
    return true;
  }

  Future<bool> updateTask(Task task) async{
    await _simulateDelay();
    if(_shouldFail()){
      throw Exception('api error: Failed to update task');
    }
    return true;
  }

  Future<bool> deleteTask(String? id) async{
    await _simulateDelay();
    if(_shouldFail()){
      throw Exception('api error: Failed to delete task');
    }
    return true;
  }
}