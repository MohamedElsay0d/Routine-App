enum HabitIcon {
  sun,
  journal,
  water,
  moon,
  leaf,
  heart,
  coffee,
  flame,
  music,
  edit,
  bell,
  clock,
}

class HabitModel {
  const HabitModel({
    required this.id,
    required this.title,
    required this.icon,
    required this.accentIndex,
    required this.weekDays,
    required this.createdAt,
    this.reminderMinutes,
    this.timesPerWeek,
    this.notes,
  });

  final String id;
  final String title;
  final HabitIcon icon;
  final int accentIndex;
  final Set<int> weekDays;
  final int? reminderMinutes;
  final int? timesPerWeek;
  final String? notes;

  /// Also used as the habit's start date (Add habit → Step 3).
  final DateTime createdAt;

  bool isScheduledOn(DateTime date) {
    final day = DateTime(date.year, date.month, date.day);
    final start = createdAt.toLocal();
    final startDay = DateTime(start.year, start.month, start.day);
    if (day.isBefore(startDay)) return false;
    if (timesPerWeek != null) return true;
    return weekDays.contains(date.weekday);
  }

  static const Object _unset = Object();

  HabitModel copyWith({
    String? id,
    String? title,
    HabitIcon? icon,
    int? accentIndex,
    Set<int>? weekDays,
    Object? reminderMinutes = _unset,
    Object? timesPerWeek = _unset,
    Object? notes = _unset,
    DateTime? createdAt,
  }) {
    return HabitModel(
      id: id ?? this.id,
      title: title ?? this.title,
      icon: icon ?? this.icon,
      accentIndex: accentIndex ?? this.accentIndex,
      weekDays: weekDays ?? this.weekDays,
      reminderMinutes: identical(reminderMinutes, _unset)
          ? this.reminderMinutes
          : reminderMinutes as int?,
      timesPerWeek: identical(timesPerWeek, _unset)
          ? this.timesPerWeek
          : timesPerWeek as int?,
      notes: identical(notes, _unset) ? this.notes : notes as String?,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toJson() {
    final sortedWeekdays = weekDays.toList()..sort();
    return <String, dynamic>{
      'id': id,
      'title': title,
      'icon': icon.name,
      'accentIndex': accentIndex,
      'weekdays': sortedWeekdays,
      'reminderMinutes': reminderMinutes,
      'timesPerWeek': timesPerWeek,
      'notes': notes,
      'createdAt': createdAt.toUtc().toIso8601String(),
    };
  }

  factory HabitModel.fromJson(Map<String, dynamic> json) {
    return HabitModel(
      id: json['id'] as String,
      title: json['title'] as String,
      icon: HabitIcon.values.firstWhere(
        (value) => value.name == json['icon'],
        orElse: () => HabitIcon.sun,
      ),
      accentIndex: json['accentIndex'] as int? ?? 0,
      weekDays: ((json['weekdays'] as List<dynamic>?) ?? const <dynamic>[])
          .map((value) => value as int)
          .toSet(),
      reminderMinutes: json['reminderMinutes'] as int?,
      timesPerWeek: json['timesPerWeek'] as int?,
      notes: json['notes'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is HabitModel &&
            other.id == id &&
            other.title == title &&
            other.icon == icon &&
            other.accentIndex == accentIndex &&
            _sameWeekdays(other.weekDays) &&
            other.reminderMinutes == reminderMinutes &&
            other.timesPerWeek == timesPerWeek &&
            other.notes == notes &&
            other.createdAt == createdAt;
  }

  bool _sameWeekdays(Set<int> other) {
    return weekDays.length == other.length && weekDays.containsAll(other);
  }

  @override
  int get hashCode {
    final sortedWeekdays = weekDays.toList()..sort();
    return Object.hash(
      id,
      title,
      icon,
      accentIndex,
      Object.hashAll(sortedWeekdays),
      reminderMinutes,
      timesPerWeek,
      notes,
      createdAt,
    );
  }

  @override
  String toString() => 'Habit($id, $title)';
}
