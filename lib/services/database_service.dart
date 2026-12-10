import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/exercise.dart';
import '../models/meal.dart';
import '../models/scheduled_session.dart';
import '../models/user_profile.dart';
import '../models/workout.dart';

class DatabaseService {
  static const String _workoutsKey = 'fitlife_workouts';
  static const String _mealsKey = 'fitlife_meals';
  static const String _sessionsKey = 'fitlife_sessions';
  static const String _weightHistoryKey = 'fitlife_weight_history';
  static const String _profileNameKey = 'fitlife_profile_name';
  static const String _profileEmailKey = 'fitlife_profile_email';
  static const String _currentWeightKey = 'fitlife_current_weight';
  static const String _targetWeightKey = 'fitlife_target_weight';
  static const String _calorieGoalKey = 'fitlife_calorie_goal';
  static const String _proteinGoalKey = 'fitlife_protein_goal';
  static const String _carbsGoalKey = 'fitlife_carbs_goal';
  static const String _fatsGoalKey = 'fitlife_fats_goal';
  static const String _weeklyGoalKey = 'fitlife_weekly_goal';
  static const String _completedSessionsKey = 'fitlife_completed_sessions';

  Future<List<Workout>> getWorkouts() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_workoutsKey);
    if (raw == null || raw.isEmpty) {
      final defaults = _initialWorkouts();
      await saveWorkouts(defaults);
      return defaults;
    }
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((e) => Workout.fromMap(Map<String, dynamic>.from(e as Map)))
        .toList();
  }

  Future<void> saveWorkouts(List<Workout> workouts) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(workouts.map((w) => w.toMap()).toList());
    await prefs.setString(_workoutsKey, encoded);
  }

  Future<List<Meal>> getMeals() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_mealsKey);
    if (raw == null || raw.isEmpty) {
      final defaults = _initialMeals();
      await saveMeals(defaults);
      return defaults;
    }
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((e) => Meal.fromMap(Map<String, dynamic>.from(e as Map)))
        .toList();
  }

  Future<void> saveMeals(List<Meal> meals) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(meals.map((m) => m.toMap()).toList());
    await prefs.setString(_mealsKey, encoded);
  }

  Future<List<ScheduledSession>> getScheduledSessions() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_sessionsKey);
    if (raw == null || raw.isEmpty) {
      final defaults = _initialSessions();
      await saveScheduledSessions(defaults);
      return defaults;
    }
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map(
          (e) => ScheduledSession.fromMap(Map<String, dynamic>.from(e as Map)),
        )
        .toList();
  }

  Future<void> saveScheduledSessions(List<ScheduledSession> sessions) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(sessions.map((s) => s.toMap()).toList());
    await prefs.setString(_sessionsKey, encoded);
  }

  Future<List<double>> getWeightHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_weightHistoryKey);
    if (raw == null || raw.isEmpty) {
      final defaults = [80.0, 79.4, 78.8, 78.5, 78.0];
      await saveWeightHistory(defaults);
      return defaults;
    }
    return raw.map(double.parse).toList();
  }

  Future<void> saveWeightHistory(List<double> weights) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _weightHistoryKey,
      weights.map((w) => w.toString()).toList(),
    );
  }

  Future<UserProfile> getProfile() async {
    final prefs = await SharedPreferences.getInstance();
    return UserProfile(
      fullName: prefs.getString(_profileNameKey) ?? 'Alex Martin',
      email: prefs.getString(_profileEmailKey) ?? 'alex.martin@fitlife.app',
      currentWeightKg: prefs.getDouble(_currentWeightKey) ?? 78.0,
      targetWeightKg: prefs.getDouble(_targetWeightKey) ?? 75.0,
      dailyCalorieGoal: prefs.getInt(_calorieGoalKey) ?? 2200,
      proteinGoalGrams: prefs.getInt(_proteinGoalKey) ?? 150,
      carbsGoalGrams: prefs.getInt(_carbsGoalKey) ?? 230,
      fatsGoalGrams: prefs.getInt(_fatsGoalKey) ?? 70,
      weeklyWorkoutGoal: prefs.getInt(_weeklyGoalKey) ?? 4,
      completedSessionsCount: prefs.getInt(_completedSessionsKey) ?? 12,
    );
  }

  Future<void> saveProfile(UserProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_profileNameKey, profile.fullName);
    await prefs.setString(_profileEmailKey, profile.email);
    await prefs.setDouble(_currentWeightKey, profile.currentWeightKg);
    await prefs.setDouble(_targetWeightKey, profile.targetWeightKg);
    await prefs.setInt(_calorieGoalKey, profile.dailyCalorieGoal);
    await prefs.setInt(_proteinGoalKey, profile.proteinGoalGrams);
    await prefs.setInt(_carbsGoalKey, profile.carbsGoalGrams);
    await prefs.setInt(_fatsGoalKey, profile.fatsGoalGrams);
    await prefs.setInt(_weeklyGoalKey, profile.weeklyWorkoutGoal);
    await prefs.setInt(_completedSessionsKey, profile.completedSessionsCount);
  }

  List<Workout> _initialWorkouts() {
    return const [
      Workout(
        id: 'w1',
        title: 'Push - Haut du corps',
        category: 'Haut du corps',
        durationMinutes: 45,
        level: 'Intermédiaire',
        isFavorite: true,
        exercises: [
          Exercise(name: 'Développé couché', setsRepsLabel: '4 × 10 reps'),
          Exercise(name: 'Développé militaire', setsRepsLabel: '3 × 12 reps'),
          Exercise(name: 'Écartés poulie', setsRepsLabel: '3 × 15 reps'),
          Exercise(name: 'Extensions triceps', setsRepsLabel: '3 × 12 reps'),
        ],
      ),
      Workout(
        id: 'w2',
        title: 'Jambes & Fessiers',
        category: 'Bas du corps',
        durationMinutes: 50,
        level: 'Avancé',
        isFavorite: false,
        exercises: [
          Exercise(name: 'Squat barre', setsRepsLabel: '4 × 8 reps'),
          Exercise(name: 'Presse à cuisses', setsRepsLabel: '3 × 12 reps'),
          Exercise(name: 'Fentes marchées', setsRepsLabel: '3 × 12 reps'),
          Exercise(name: 'Mollets debout', setsRepsLabel: '4 × 15 reps'),
        ],
      ),
      Workout(
        id: 'w3',
        title: 'Full Body Express',
        category: 'Full body',
        durationMinutes: 35,
        level: 'Débutant',
        isFavorite: true,
        exercises: [
          Exercise(name: 'Goblet Squat', setsRepsLabel: '3 × 12 reps'),
          Exercise(name: 'Pompes', setsRepsLabel: '3 × 15 reps'),
          Exercise(name: 'Rowing haltères', setsRepsLabel: '3 × 12 reps'),
          Exercise(name: 'Gainage planche', setsRepsLabel: '3 × 45 sec'),
        ],
      ),
      Workout(
        id: 'w4',
        title: 'HIIT Cardio Brûle-Graisses',
        category: 'Cardio',
        durationMinutes: 30,
        level: 'Intermédiaire',
        isFavorite: false,
        exercises: [
          Exercise(name: 'Burpees', setsRepsLabel: '4 × 40 sec'),
          Exercise(name: 'Mountain Climbers', setsRepsLabel: '4 × 40 sec'),
          Exercise(name: 'Jumping Jacks', setsRepsLabel: '4 × 45 sec'),
          Exercise(name: 'Sprint sur place', setsRepsLabel: '4 × 30 sec'),
        ],
      ),
    ];
  }

  List<Meal> _initialMeals() {
    return const [
      Meal(
        id: 'm1',
        mealType: 'Petit-déjeuner',
        description: 'Flocons d\'avoine, banane & whey',
        calories: 520,
        proteinGrams: 35,
        carbsGrams: 64,
        fatsGrams: 12,
      ),
      Meal(
        id: 'm2',
        mealType: 'Déjeuner',
        description: 'Poulet grillé, riz basmati & brocoli',
        calories: 680,
        proteinGrams: 52,
        carbsGrams: 72,
        fatsGrams: 18,
      ),
      Meal(
        id: 'm3',
        mealType: 'Collation',
        description: 'Yaourt grec & amandes',
        calories: 250,
        proteinGrams: 18,
        carbsGrams: 16,
        fatsGrams: 12,
      ),
    ];
  }

  List<ScheduledSession> _initialSessions() {
    final now = DateTime.now();
    return [
      ScheduledSession(
        id: 's1',
        workoutId: 'w1',
        title: 'Push - Haut du corps',
        category: 'Haut du corps',
        date: DateTime(now.year, now.month, now.day),
        startTime: '18:00',
        durationMinutes: 45,
      ),
      ScheduledSession(
        id: 's2',
        workoutId: 'w2',
        title: 'Jambes & Fessiers',
        category: 'Bas du corps',
        date: DateTime(
          now.year,
          now.month,
          now.day,
        ).add(const Duration(days: 2)),
        startTime: '17:30',
        durationMinutes: 50,
      ),
    ];
  }
}
