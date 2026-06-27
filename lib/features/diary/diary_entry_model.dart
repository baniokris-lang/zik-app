class DiaryEntry {
  final int? id;
  final DateTime date;
  final int painLevel;
  final int moodLevel;
  final String cyclePhase;
  final String? notes;

  DiaryEntry({
    this.id,
    required this.date,
    required this.painLevel,
    required this.moodLevel,
    required this.cyclePhase,
    this.notes,
  });

  DiaryEntry copyWith({int? id}) => DiaryEntry(
        id: id ?? this.id,
        date: date,
        painLevel: painLevel,
        moodLevel: moodLevel,
        cyclePhase: cyclePhase,
        notes: notes,
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'date': date.toIso8601String(),
        'pain_level': painLevel,
        'mood_level': moodLevel,
        'cycle_phase': cyclePhase,
        'notes': notes,
      };

  factory DiaryEntry.fromMap(Map<String, dynamic> map) => DiaryEntry(
        id: map['id'],
        date: DateTime.parse(map['date']),
        painLevel: map['pain_level'],
        moodLevel: map['mood_level'],
        cyclePhase: map['cycle_phase'],
        notes: map['notes'],
      );
}
