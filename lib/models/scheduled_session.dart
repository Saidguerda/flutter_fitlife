class ScheduledSession {
  final String id;
  final String workoutId;
  final String title;
  final String category;
  final DateTime date;
  final String startTime;
  final int durationMinutes;

  const ScheduledSession({
    required this.id,
    required this.workoutId,
    required this.title,
    required this.category,
    required this.date,
    required this.startTime,
    required this.durationMinutes,
  });

  ScheduledSession copyWith({
    String? id,
    String? workoutId,
    String? title,
    String? category,
    DateTime? date,
    String? startTime,
    int? durationMinutes,
  }) {
    return ScheduledSession(
      id: id ?? this.id,
      workoutId: workoutId ?? this.workoutId,
      title: title ?? this.title,
      category: category ?? this.category,
      date: date ?? this.date,
      startTime: startTime ?? this.startTime,
      durationMinutes: durationMinutes ?? this.durationMinutes,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'workoutId': workoutId,
    'title': title,
    'category': category,
    'date': date.toIso8601String(),
    'startTime': startTime,
    'durationMinutes': durationMinutes,
  };

  factory ScheduledSession.fromMap(Map<String, dynamic> map) =>
      ScheduledSession(
        id: map['id'] as String,
        workoutId: map['workoutId'] as String? ?? '',
        title: map['title'] as String,
        category: map['category'] as String,
        date: DateTime.parse(map['date'] as String),
        startTime: map['startTime'] as String,
        durationMinutes: map['durationMinutes'] as int,
      );
}
