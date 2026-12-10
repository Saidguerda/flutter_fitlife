class Meal {
  final String id;
  final String mealType;
  final String description;
  final int calories;
  final int proteinGrams;
  final int carbsGrams;
  final int fatsGrams;

  const Meal({
    required this.id,
    required this.mealType,
    required this.description,
    required this.calories,
    required this.proteinGrams,
    required this.carbsGrams,
    required this.fatsGrams,
  });

  Meal copyWith({
    String? id,
    String? mealType,
    String? description,
    int? calories,
    int? proteinGrams,
    int? carbsGrams,
    int? fatsGrams,
  }) {
    return Meal(
      id: id ?? this.id,
      mealType: mealType ?? this.mealType,
      description: description ?? this.description,
      calories: calories ?? this.calories,
      proteinGrams: proteinGrams ?? this.proteinGrams,
      carbsGrams: carbsGrams ?? this.carbsGrams,
      fatsGrams: fatsGrams ?? this.fatsGrams,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'mealType': mealType,
    'description': description,
    'calories': calories,
    'proteinGrams': proteinGrams,
    'carbsGrams': carbsGrams,
    'fatsGrams': fatsGrams,
  };

  factory Meal.fromMap(Map<String, dynamic> map) => Meal(
    id: map['id'] as String,
    mealType: map['mealType'] as String,
    description: map['description'] as String,
    calories: map['calories'] as int,
    proteinGrams: map['proteinGrams'] as int,
    carbsGrams: map['carbsGrams'] as int,
    fatsGrams: map['fatsGrams'] as int,
  );
}
