class UserProfile {
  final String fullName;
  final String email;
  final double currentWeightKg;
  final double targetWeightKg;
  final int dailyCalorieGoal;
  final int proteinGoalGrams;
  final int carbsGoalGrams;
  final int fatsGoalGrams;
  final int weeklyWorkoutGoal;
  final int completedSessionsCount;

  const UserProfile({
    required this.fullName,
    required this.email,
    required this.currentWeightKg,
    required this.targetWeightKg,
    required this.dailyCalorieGoal,
    required this.proteinGoalGrams,
    required this.carbsGoalGrams,
    required this.fatsGoalGrams,
    required this.weeklyWorkoutGoal,
    required this.completedSessionsCount,
  });

  UserProfile copyWith({
    String? fullName,
    String? email,
    double? currentWeightKg,
    double? targetWeightKg,
    int? dailyCalorieGoal,
    int? proteinGoalGrams,
    int? carbsGoalGrams,
    int? fatsGoalGrams,
    int? weeklyWorkoutGoal,
    int? completedSessionsCount,
  }) {
    return UserProfile(
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      currentWeightKg: currentWeightKg ?? this.currentWeightKg,
      targetWeightKg: targetWeightKg ?? this.targetWeightKg,
      dailyCalorieGoal: dailyCalorieGoal ?? this.dailyCalorieGoal,
      proteinGoalGrams: proteinGoalGrams ?? this.proteinGoalGrams,
      carbsGoalGrams: carbsGoalGrams ?? this.carbsGoalGrams,
      fatsGoalGrams: fatsGoalGrams ?? this.fatsGoalGrams,
      weeklyWorkoutGoal: weeklyWorkoutGoal ?? this.weeklyWorkoutGoal,
      completedSessionsCount:
          completedSessionsCount ?? this.completedSessionsCount,
    );
  }
}
