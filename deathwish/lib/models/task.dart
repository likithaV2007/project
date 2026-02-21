import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

part 'task.g.dart';

@HiveType(typeId: 0)
enum RepeatType {
  @HiveField(0)
  none,
  @HiveField(1)
  daily,
  @HiveField(2)
  weekly,
  @HiveField(3)
  monthly,
}

@HiveType(typeId: 1)
class Task extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  bool isCompleted;

  @HiveField(3)
  bool isImportant;

  @HiveField(4)
  bool isInMyDay;

  @HiveField(5)
  DateTime createdAt;

  @HiveField(6)
  DateTime? dueDate;

  @HiveField(7)
  DateTime? reminderAt;

  @HiveField(8)
  RepeatType repeatType;

  @HiveField(9)
  String notes;

  @HiveField(10)
  List<SubTask> steps;

  @HiveField(11)
  List<TaskAttachment> attachments;

  Task({
    String? id,
    required this.title,
    this.isCompleted = false,
    this.isImportant = false,
    this.isInMyDay = false,
    DateTime? createdAt,
    this.dueDate,
    this.reminderAt,
    this.repeatType = RepeatType.none,
    this.notes = '',
    List<SubTask>? steps,
    List<TaskAttachment>? attachments,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now(),
        steps = steps ?? [],
        attachments = attachments ?? [];

  Task copyWith({
    String? id,
    String? title,
    bool? isCompleted,
    bool? isImportant,
    bool? isInMyDay,
    DateTime? createdAt,
    DateTime? dueDate,
    DateTime? reminderAt,
    RepeatType? repeatType,
    String? notes,
    List<SubTask>? steps,
    List<TaskAttachment>? attachments,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
      isImportant: isImportant ?? this.isImportant,
      isInMyDay: isInMyDay ?? this.isInMyDay,
      createdAt: createdAt ?? this.createdAt,
      dueDate: dueDate ?? this.dueDate,
      reminderAt: reminderAt ?? this.reminderAt,
      repeatType: repeatType ?? this.repeatType,
      notes: notes ?? this.notes,
      steps: steps ?? this.steps,
      attachments: attachments ?? this.attachments,
    );
  }
}

@HiveType(typeId: 2)
class SubTask extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  bool isCompleted;

  SubTask({
    String? id,
    required this.title,
    this.isCompleted = false,
  }) : id = id ?? const Uuid().v4();

  SubTask copyWith({
    String? id,
    String? title,
    bool? isCompleted,
  }) {
    return SubTask(
      id: id ?? this.id,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

@HiveType(typeId: 3)
class TaskAttachment extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String filePath;

  @HiveField(2)
  String fileType;

  @HiveField(3)
  String fileName;

  TaskAttachment({
    String? id,
    required this.filePath,
    required this.fileType,
    required this.fileName,
  }) : id = id ?? const Uuid().v4();
}