class Exercise {
  final String name;
  final String setsRepsLabel;

  const Exercise({required this.name, required this.setsRepsLabel});

  Exercise copyWith({String? name, String? setsRepsLabel}) {
    return Exercise(
      name: name ?? this.name,
      setsRepsLabel: setsRepsLabel ?? this.setsRepsLabel,
    );
  }

  Map<String, dynamic> toMap() => {
    'name': name,
    'setsRepsLabel': setsRepsLabel,
  };

  factory Exercise.fromMap(Map<String, dynamic> map) => Exercise(
    name: map['name'] as String? ?? '',
    setsRepsLabel: map['setsRepsLabel'] as String? ?? '',
  );
}
