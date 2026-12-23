import 'package:routine_app/core/utils/date_key.dart';

enum MoodLevel { great, good, okay, low, bad }

class JournalEntryModel {
  const JournalEntryModel({
    required this.date,
    required this.mood,
    this.note,
    required this.createdAt,
  });
  final DateTime date;
  final MoodLevel mood;
  final String? note;
  final DateTime createdAt;

  static const Object _unset = Object();

  JournalEntryModel copyWith({
    DateTime? date,
    MoodLevel? mood,
    Object? note = _unset,
    DateTime? createdAt,
  }) {
    return JournalEntryModel(
      date: date ?? this.date,
      mood: mood ?? this.mood,
      note: identical(note, _unset) ? this.note : note as String?,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'date': dateKey(date),
      'mood': mood.name,
      'note': note,
      'createdAt': createdAt.toUtc().toIso8601String(),
    };
  }

  factory JournalEntryModel.fromJson(Map<String, dynamic> json) {
    return JournalEntryModel(
      date: dateFromKey(json['date'] as String),
      mood: MoodLevel.values.firstWhere(
        (value) => value.name == json['mood'],
        orElse: () => MoodLevel.good,
      ),
      note: json['note'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is JournalEntryModel &&
            other.date == date &&
            other.mood == mood &&
            other.note == note &&
            other.createdAt == createdAt;
  }

  @override
  int get hashCode => Object.hash(date, mood, note, createdAt);

  @override
  String toString() => 'JournalEntryModel(${dateKey(date)}, ${mood.name})';
}
