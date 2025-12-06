class CycleEntry {
  final String id;
  final String userId;
  final DateTime date;
  final FlowIntensity? flowIntensity;
  final List<Symptom> symptoms;
  final Mood? mood;
  final int? energyLevel;
  final String? notes;
  final List<String> mediaUrls;
  final String? addedBy;
  final DateTime createdAt;

  CycleEntry({
    required this.id,
    required this.userId,
    required this.date,
    this.flowIntensity,
    this.symptoms = const [],
    this.mood,
    this.energyLevel,
    this.notes,
    this.mediaUrls = const [],
    this.addedBy,
    required this.createdAt,
  });

  factory CycleEntry.fromMap(Map<String, dynamic> map) {
    return CycleEntry(
      id: map['id'] ?? '',
      userId: map['userId'] ?? '',
      date: DateTime.parse(map['date']),
      flowIntensity: map['flowIntensity'] != null
          ? FlowIntensity.values.firstWhere(
              (e) => e.toString() == 'FlowIntensity.${map['flowIntensity']}')
          : null,
      symptoms: (map['symptoms'] as List<dynamic>?)
              ?.map((s) => Symptom.values.firstWhere(
                  (e) => e.toString() == 'Symptom.$s'))
              .toList() ??
          [],
      mood: map['mood'] != null
          ? Mood.values.firstWhere((e) => e.toString() == 'Mood.${map['mood']}')
          : null,
      energyLevel: map['energyLevel'],
      notes: map['notes'],
      mediaUrls: List<String>.from(map['mediaUrls'] ?? []),
      addedBy: map['addedBy'],
      createdAt: DateTime.parse(map['createdAt']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'date': date.toIso8601String(),
      'flowIntensity': flowIntensity?.toString().split('.').last,
      'symptoms': symptoms.map((s) => s.toString().split('.').last).toList(),
      'mood': mood?.toString().split('.').last,
      'energyLevel': energyLevel,
      'notes': notes,
      'mediaUrls': mediaUrls,
      'addedBy': addedBy,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}

enum FlowIntensity { light, medium, heavy }

enum Symptom { cramps, headache, bloating, backache, fatigue, nausea }

enum Mood { happy, sad, anxious, calm, irritated, excited }