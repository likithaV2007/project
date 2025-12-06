class PeriodEntry {
  final int? id;
  final DateTime date;
  final FlowLevel flow;
  final PainLevel pain;
  final MoodLevel mood;
  final String? notes;
  final DateTime createdAt;

  PeriodEntry({
    this.id,
    required this.date,
    required this.flow,
    required this.pain,
    required this.mood,
    this.notes,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date.millisecondsSinceEpoch,
      'flow': flow.index,
      'pain': pain.index,
      'mood': mood.index,
      'notes': notes,
      'created_at': createdAt.millisecondsSinceEpoch,
    };
  }

  factory PeriodEntry.fromMap(Map<String, dynamic> map) {
    return PeriodEntry(
      id: map['id'],
      date: DateTime.fromMillisecondsSinceEpoch(map['date']),
      flow: FlowLevel.values[map['flow']],
      pain: PainLevel.values[map['pain']],
      mood: MoodLevel.values[map['mood']],
      notes: map['notes'],
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['created_at']),
    );
  }
}

enum FlowLevel {
  none,    // No flow
  light,   // Light flow
  medium,  // Medium flow
  heavy,   // Heavy flow
}

enum PainLevel {
  none,    // No pain
  mild,    // Mild discomfort
  medium,  // Noticeable pain
  severe,  // Severe pain
}

enum MoodLevel {
  happy,   // Happy/good mood
  neutral, // Neutral mood
  sad,     // Sad/down mood
  angry,   // Irritated/angry
}