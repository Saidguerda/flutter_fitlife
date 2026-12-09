import 'exercise.dart';

class Workout {
  final String id;
  final String title;
  final String category;
  final int durationMinutes;
  final String level;
  final bool isFavorite;
  final List<Exercise> exercises;

  const Workout({
    required this.id,
    required this.title,
    required this.category,
    required this.durationMinutes,
    required this.level,
    this.isFavorite = false,
    this.exercises = const [],
  });

  Workout copyWith({
    String? id,
    String? title,
    String? category,
    int? durationMinutes,
    String? level,
    bool? isFavorite,
    List<Exercise>? exercises,
  }) {
    return Workout(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      level: level ?? this.level,
      isFavorite: isFavorite ?? this.isFavorite,
      exercises: exercises ?? this.exercises,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'category': category,
    'durationMinutes': durationMinutes,
    'level': level,
    'isFavorite': isFavorite,
    'exercises': exercises.map((e) => e.toMap()).toList(),
  };

  factory Workout.fromMap(Map<String, dynamic> map) => Workout(
    id: map['id'] as String,
    title: map['title'] as String,
    category: map['category'] as String,
    durationMinutes: map['durationMinutes'] as int,
    level: map['level'] as String,
    isFavorite: map['isFavorite'] as bool? ?? false,
    exercises: (map['exercises'] as List<dynamic>? ?? [])
        .map((e) => Exercise.fromMap(Map<String, dynamic>.from(e as Map)))
        .toList(),
  );
}
