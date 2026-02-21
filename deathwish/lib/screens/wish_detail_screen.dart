import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';
import '../utils/app_colors.dart';
import '../models/task.dart';
import '../providers/task_provider.dart';
import '../services/notification_service.dart';
import 'dart:io';
import '../services/database_service.dart';

class WishDetailScreen extends ConsumerStatefulWidget {
  final String? taskId;
  final String? wishTitle;
  final String wishType;

  const WishDetailScreen({
    super.key,
    this.taskId,
    this.wishTitle,
    required this.wishType,
  });

  @override
  ConsumerState<WishDetailScreen> createState() => _WishDetailScreenState();
}

class _WishDetailScreenState extends ConsumerState<WishDetailScreen> {
  final _noteController = TextEditingController();
  final _stepController = TextEditingController();
  bool _showAddStep = false;

  String? _effectiveTaskId;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _effectiveTaskId = widget.taskId;
    
    if (_effectiveTaskId == null && widget.wishTitle != null) {
      _findOrCreateTask();
    } else {
      _isLoading = false;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_effectiveTaskId != null) {
          _initController();
        }
      });
    }
  }

  Future<void> _findOrCreateTask() async {
    try {
      final tasks = DatabaseService.getAllTasks();
      // Simple loop to find match
      Task? existingTask;
      for (var t in tasks) {
        if (t.title == widget.wishTitle) {
          existingTask = t;
          break;
        }
      }

      if (existingTask != null) {
        if (mounted) {
          setState(() {
            _effectiveTaskId = existingTask!.id;
            _isLoading = false;
          });
          _initController();
        }
      } else {
        final newTask = Task(title: widget.wishTitle!);
        await DatabaseService.saveTask(newTask);
        if (mounted) {
          setState(() {
            _effectiveTaskId = newTask.id;
            _isLoading = false;
          });
          _initController();
        }
      }
    } catch (e) {
      debugPrint('Error finding/creating task: $e');
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _initController() {
    if (_effectiveTaskId == null) return;
    // We use ref.read here just to init values, but be careful ensuring provider is ready
    // The provider creates a notifier which loads from DB.
    final task = DatabaseService.getTask(_effectiveTaskId!);
    if (task != null) {
      _noteController.text = task.notes;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (_effectiveTaskId == null) {
       return Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
           leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: const Center(
          child: Text('Task not found', style: TextStyle(color: Colors.white)),
        ),
      );
    }

    final task = ref.watch(taskProvider(_effectiveTaskId!));
    final taskNotifier = ref.read(taskProvider(_effectiveTaskId!).notifier);

    if (task == null) {
      return Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: const Center(
          child: Text('Task not found', style: TextStyle(color: Colors.white)),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Now',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
        actions: [
          IconButton(
            onPressed: () => taskNotifier.toggleImportant(),
            icon: Icon(
              task.isImportant ? Icons.star : Icons.star_border,
              color: task.isImportant ? AppColors.primary : Colors.white,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTaskHeader(task, taskNotifier),
            const SizedBox(height: 20),
            _buildStepsList(task, taskNotifier),
            if (_showAddStep) _buildAddStepField(taskNotifier),
            _buildAddStepButton(),
            const SizedBox(height: 30),
            const Divider(color: Colors.grey),
            const SizedBox(height: 20),
            _buildActionTiles(task, taskNotifier),
            const SizedBox(height: 30),
            _buildNotesSection(taskNotifier),
            const SizedBox(height: 30),
            _buildAttachments(task, taskNotifier),
            const SizedBox(height: 30),
            _buildFooter(task, taskNotifier),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskHeader(Task task, TaskNotifier taskNotifier) {
    return Row(
      children: [
        GestureDetector(
          onTap: () => taskNotifier.toggleComplete(),
          child: Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.grey, width: 2),
              color: task.isCompleted ? AppColors.primary : Colors.transparent,
            ),
            child: task.isCompleted
                ? const Icon(Icons.check, size: 16, color: Colors.black)
                : null,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: TextFormField(
            initialValue: task.title,
            style: TextStyle(
              fontSize: 20,
              color: Colors.white,
              fontWeight: FontWeight.w600,
              decoration: task.isCompleted ? TextDecoration.lineThrough : null,
            ),
            decoration: const InputDecoration(
              border: InputBorder.none,
              hintText: 'Task title',
              hintStyle: TextStyle(color: Colors.grey),
            ),
            onChanged: (value) => taskNotifier.updateTitle(value),
          ),
        ),
      ],
    );
  }

  Widget _buildStepsList(Task task, TaskNotifier taskNotifier) {
    if (task.steps.isEmpty) return const SizedBox.shrink();
    
    return Column(
      children: task.steps.map((step) => 
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(
            children: [
              const SizedBox(width: 40),
              GestureDetector(
                onTap: () => taskNotifier.toggleStep(step.id),
                child: Icon(
                  step.isCompleted ? Icons.check_circle : Icons.radio_button_unchecked,
                  color: step.isCompleted ? AppColors.primary : Colors.grey,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  step.title,
                  style: TextStyle(
                    color: step.isCompleted ? Colors.grey : Colors.white,
                    decoration: step.isCompleted ? TextDecoration.lineThrough : null,
                  ),
                ),
              ),
              IconButton(
                onPressed: () => taskNotifier.deleteStep(step.id),
                icon: const Icon(Icons.close, color: Colors.grey, size: 16),
              ),
            ],
          ),
        ),
      ).toList(),
    );
  }

  Widget _buildAddStepField(TaskNotifier taskNotifier) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: [
          const SizedBox(width: 40),
          const Icon(Icons.radio_button_unchecked, color: Colors.grey, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: _stepController,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                hintText: 'Next step',
                hintStyle: TextStyle(color: Colors.grey),
                border: InputBorder.none,
              ),
              onSubmitted: (value) {
                if (value.trim().isNotEmpty) {
                  taskNotifier.addStep(value.trim());
                  _stepController.clear();
                  setState(() => _showAddStep = false);
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddStepButton() {
    return GestureDetector(
      onTap: () => setState(() => _showAddStep = !_showAddStep),
      child: Padding(
        padding: const EdgeInsets.only(top: 16),
        child: Row(
          children: [
            Icon(Icons.add, color: AppColors.primary, size: 20),
            const SizedBox(width: 16),
            Text(
              'Add step',
              style: TextStyle(color: AppColors.primary, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionTiles(Task task, TaskNotifier taskNotifier) {
    return Column(
      children: [
        _buildActionTile(
          Icons.wb_sunny_outlined,
          task.isInMyDay ? 'Added to My Day' : 'Add to My Day',
          task.isInMyDay ? AppColors.primary : Colors.grey[400],
          () => taskNotifier.toggleMyDay(),
        ),
        const SizedBox(height: 20),
        _buildActionTile(
          Icons.notifications_outlined,
          task.reminderAt != null 
              ? 'Remind me at ${_formatDateTime(task.reminderAt!)}' 
              : 'Remind me',
          task.reminderAt != null ? AppColors.primary : Colors.grey[400],
          () => _showReminderPicker(task, taskNotifier),
        ),
        const SizedBox(height: 20),
        _buildActionTile(
          Icons.calendar_today_outlined,
          task.dueDate != null 
              ? 'Due ${_formatDate(task.dueDate!)}' 
              : 'Add due date',
          _getDueDateColor(task.dueDate),
          () => _showDueDatePicker(task, taskNotifier),
        ),
        const SizedBox(height: 20),
        _buildActionTile(
          Icons.repeat,
          _getRepeatText(task.repeatType),
          task.repeatType != RepeatType.none ? AppColors.primary : Colors.grey[400],
          () => _showRepeatPicker(task, taskNotifier),
        ),
        const SizedBox(height: 20),
        _buildActionTile(
          Icons.attach_file,
          'Add file',
          AppColors.primary,
          () => taskNotifier.addAttachment(),
        ),
      ],
    );
  }

  Widget _buildActionTile(IconData icon, String title, Color? color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              style: TextStyle(color: color, fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotesSection(TaskNotifier taskNotifier) {
    return TextField(
      controller: _noteController,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: 'Add note',
        hintStyle: TextStyle(color: Colors.grey[600]),
        border: InputBorder.none,
      ),
      maxLines: 3,
      onChanged: (value) => taskNotifier.updateNotes(value),
    );
  }

  Widget _buildAttachments(Task task, TaskNotifier taskNotifier) {
    if (task.attachments.isEmpty) return const SizedBox.shrink();
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: task.attachments.map((attachment) => 
        Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.grey[900],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Icon(Icons.insert_drive_file, color: AppColors.primary, size: 20),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  attachment.fileName,
                  style: const TextStyle(color: Colors.white),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              IconButton(
                onPressed: () => taskNotifier.deleteAttachment(attachment.id),
                icon: const Icon(Icons.close, color: Colors.grey, size: 16),
              ),
            ],
          ),
        ),
      ).toList(),
    );
  }

  Widget _buildFooter(Task task, TaskNotifier taskNotifier) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Created on ${_formatDate(task.createdAt)}',
          style: TextStyle(color: Colors.grey[600], fontSize: 12),
        ),
        IconButton(
          onPressed: () => _showDeleteDialog(taskNotifier),
          icon: const Icon(Icons.delete_outline, color: Colors.grey),
        ),
      ],
    );
  }

  Future<void> _showReminderPicker(Task task, TaskNotifier taskNotifier) async {
    final date = await showDatePicker(
      context: context,
      initialDate: task.reminderAt ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    
    if (date != null && mounted) {
      final time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(task.reminderAt ?? DateTime.now()),
      );
      
      if (time != null) {
        final reminder = DateTime(date.year, date.month, date.day, time.hour, time.minute);
        if (reminder.isAfter(DateTime.now())) {
          taskNotifier.setReminder(reminder);
        } else {
          _showError('Reminder must be in the future');
        }
      }
    }
  }

  Future<void> _showDueDatePicker(Task task, TaskNotifier taskNotifier) async {
    final date = await showDatePicker(
      context: context,
      initialDate: task.dueDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365 * 5)),
    );
    
    if (date != null) {
      taskNotifier.setDueDate(date);
    }
  }

  Future<void> _showRepeatPicker(Task task, TaskNotifier taskNotifier) async {
    await showModalBottomSheet(
      context: context,
      backgroundColor: Colors.grey[900],
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: RepeatType.values.map((type) => 
          ListTile(
            title: Text(
              _getRepeatText(type),
              style: const TextStyle(color: Colors.white),
            ),
            trailing: task.repeatType == type 
                ? Icon(Icons.check, color: AppColors.primary) 
                : null,
            onTap: () {
              taskNotifier.setRepeatType(type);
              Navigator.pop(context);
            },
          ),
        ).toList(),
      ),
    );
  }

  Future<void> _showDeleteDialog(TaskNotifier taskNotifier) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey[900],
        title: const Text('Delete Task', style: TextStyle(color: Colors.white)),
        content: const Text(
          'Are you sure you want to delete this task?',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('Delete', style: TextStyle(color: AppColors.primary)),
          ),
        ],
      ),
    );
    
    if (confirm == true && mounted) {
      await taskNotifier.deleteTask();
      if (mounted) Navigator.pop(context);
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  String _formatDateTime(DateTime date) {
    return '${date.day}/${date.month} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }

  Color? _getDueDateColor(DateTime? dueDate) {
    if (dueDate == null) return Colors.grey[400];
    if (dueDate.isBefore(DateTime.now())) return Colors.red;
    return AppColors.primary;
  }

  String _getRepeatText(RepeatType type) {
    switch (type) {
      case RepeatType.none:
        return 'Repeat';
      case RepeatType.daily:
        return 'Daily';
      case RepeatType.weekly:
        return 'Weekly';
      case RepeatType.monthly:
        return 'Monthly';
    }
  }

  @override
  void dispose() {
    _noteController.dispose();
    _stepController.dispose();
    super.dispose();
  }
}
