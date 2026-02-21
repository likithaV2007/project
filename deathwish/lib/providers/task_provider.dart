import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';
import '../models/task.dart';
import '../services/database_service.dart';
import '../services/notification_service.dart';

class TaskNotifier extends StateNotifier<Task?> {
  TaskNotifier(Task? task) : super(task);

  void updateTask(Task task) {
    state = task;
    DatabaseService.saveTask(task);
  }

  void toggleComplete() {
    if (state == null) return;
    final updated = state!.copyWith(isCompleted: !state!.isCompleted);
    
    if (updated.isCompleted && updated.repeatType != RepeatType.none) {
      _createNextTask(updated);
    }
    
    updateTask(updated);
  }

  void toggleImportant() {
    if (state == null) return;
    updateTask(state!.copyWith(isImportant: !state!.isImportant));
  }

  void toggleMyDay() {
    if (state == null) return;
    updateTask(state!.copyWith(isInMyDay: !state!.isInMyDay));
  }

  void updateTitle(String title) {
    if (state == null) return;
    updateTask(state!.copyWith(title: title));
  }

  void updateNotes(String notes) {
    if (state == null) return;
    updateTask(state!.copyWith(notes: notes));
  }

  void setDueDate(DateTime? date) {
    if (state == null) return;
    updateTask(state!.copyWith(dueDate: date));
  }

  void setReminder(DateTime? reminder) async {
    if (state == null) return;
    
    if (state!.reminderAt != null) {
      await NotificationService.cancelReminder(state!.id);
    }
    
    if (reminder != null) {
      await NotificationService.scheduleReminder(
        taskId: state!.id,
        title: state!.title,
        scheduledDate: reminder,
      );
    }
    
    updateTask(state!.copyWith(reminderAt: reminder));
  }

  void setRepeatType(RepeatType type) {
    if (state == null) return;
    updateTask(state!.copyWith(repeatType: type));
  }

  void addStep(String title) {
    if (state == null) return;
    final step = SubTask(title: title);
    final steps = [...state!.steps, step];
    updateTask(state!.copyWith(steps: steps));
  }

  void toggleStep(String stepId) {
    if (state == null) return;
    final steps = state!.steps.map((step) {
      if (step.id == stepId) {
        return step.copyWith(isCompleted: !step.isCompleted);
      }
      return step;
    }).toList();
    updateTask(state!.copyWith(steps: steps));
  }

  void deleteStep(String stepId) {
    if (state == null) return;
    final steps = state!.steps.where((step) => step.id != stepId).toList();
    updateTask(state!.copyWith(steps: steps));
  }

  Future<void> addAttachment() async {
    if (state == null) return;
    
    final result = await FilePicker.platform.pickFiles();
    if (result != null && result.files.single.path != null) {
      final file = result.files.single;
      final attachment = TaskAttachment(
        filePath: file.path!,
        fileType: file.extension ?? '',
        fileName: file.name,
      );
      final attachments = [...state!.attachments, attachment];
      updateTask(state!.copyWith(attachments: attachments));
    }
  }

  void deleteAttachment(String attachmentId) {
    if (state == null) return;
    final attachments = state!.attachments.where((a) => a.id != attachmentId).toList();
    updateTask(state!.copyWith(attachments: attachments));
  }

  Future<void> deleteTask() async {
    if (state == null) return;
    
    if (state!.reminderAt != null) {
      await NotificationService.cancelReminder(state!.id);
    }
    
    await DatabaseService.deleteTask(state!.id);
    state = null;
  }

  void _createNextTask(Task completedTask) {
    DateTime? nextDueDate;
    if (completedTask.dueDate != null) {
      switch (completedTask.repeatType) {
        case RepeatType.daily:
          nextDueDate = completedTask.dueDate!.add(const Duration(days: 1));
          break;
        case RepeatType.weekly:
          nextDueDate = completedTask.dueDate!.add(const Duration(days: 7));
          break;
        case RepeatType.monthly:
          nextDueDate = DateTime(
            completedTask.dueDate!.year,
            completedTask.dueDate!.month + 1,
            completedTask.dueDate!.day,
          );
          break;
        case RepeatType.none:
          break;
      }
    } else {
      switch (completedTask.repeatType) {
        case RepeatType.daily:
          nextDueDate = DateTime.now().add(const Duration(days: 1));
          break;
        case RepeatType.weekly:
          nextDueDate = DateTime.now().add(const Duration(days: 7));
          break;
        case RepeatType.monthly:
          final now = DateTime.now();
          nextDueDate = DateTime(now.year, now.month + 1, now.day);
          break;
        case RepeatType.none:
          break;
      }
    }

    final nextTask = Task(
      title: completedTask.title,
      isImportant: completedTask.isImportant,
      dueDate: nextDueDate,
      repeatType: completedTask.repeatType,
      notes: completedTask.notes,
    );

    DatabaseService.saveTask(nextTask);
  }
}

final taskProvider = StateNotifierProvider.family<TaskNotifier, Task?, String>((ref, taskId) {
  final task = DatabaseService.getTask(taskId);
  return TaskNotifier(task);
});