import 'package:hive_flutter/hive_flutter.dart';
import '../models/task.dart';

class DatabaseService {
  static const String _tasksBoxName = 'tasks';
  static Box<Task>? _tasksBox;

  static Future<void> initialize() async {
    await Hive.initFlutter();
    
    // Register adapters
    Hive.registerAdapter(TaskAdapter());
    Hive.registerAdapter(SubTaskAdapter());
    Hive.registerAdapter(TaskAttachmentAdapter());
    Hive.registerAdapter(RepeatTypeAdapter());
    
    // Open boxes
    _tasksBox = await Hive.openBox<Task>(_tasksBoxName);
  }

  static Box<Task> get tasksBox {
    if (_tasksBox == null || !_tasksBox!.isOpen) {
      throw Exception('Tasks box is not initialized');
    }
    return _tasksBox!;
  }

  static Future<void> saveTask(Task task) async {
    await tasksBox.put(task.id, task);
  }

  static Task? getTask(String id) {
    return tasksBox.get(id);
  }

  static List<Task> getAllTasks() {
    return tasksBox.values.toList();
  }

  static List<Task> getMyDayTasks() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    
    return tasksBox.values.where((task) {
      return task.isInMyDay && !task.isCompleted;
    }).toList();
  }

  static List<Task> getImportantTasks() {
    return tasksBox.values.where((task) => task.isImportant && !task.isCompleted).toList();
  }

  static List<Task> getOverdueTasks() {
    final now = DateTime.now();
    return tasksBox.values.where((task) {
      return task.dueDate != null && 
             task.dueDate!.isBefore(now) && 
             !task.isCompleted;
    }).toList();
  }

  static Future<void> deleteTask(String id) async {
    await tasksBox.delete(id);
  }

  static Future<void> updateTask(Task task) async {
    await tasksBox.put(task.id, task);
  }

  static Future<void> close() async {
    await _tasksBox?.close();
  }
}