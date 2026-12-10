import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../models/scheduled_session.dart';
import '../models/user_profile.dart';
import '../models/workout.dart';
import '../services/database_service.dart';

class FitLifeProvider extends ChangeNotifier {
  final DatabaseService _db = DatabaseService();

  bool _isLoading = true;
  List<Workout> _workouts = [];
  List<Meal> _meals = [];
  List<ScheduledSession> _sessions = [];
  List<double> _weightHistory = [];
  int _weeklyCompletedCount = 3;
  UserProfile _profile = const UserProfile(
    fullName: 'Alex Martin',
    email: 'alex.martin@fitlife.app',
    currentWeightKg: 78.0,
    targetWeightKg: 75.0,
    dailyCalorieGoal: 2200,
    proteinGoalGrams: 150,
    carbsGoalGrams: 230,
    fatsGoalGrams: 70,
    weeklyWorkoutGoal: 4,
    completedSessionsCount: 12,
  );

  bool get isLoading => _isLoading;
  List<Workout> get workouts => List.unmodifiable(_workouts);
  List<Meal> get meals => List.unmodifiable(_meals);
  List<ScheduledSession> get sessions => List.unmodifiable(_sessions);
  List<double> get weightHistory => List.unmodifiable(_weightHistory);
  int get weeklyCompletedCount => _weeklyCompletedCount;
  UserProfile get profile => _profile;

  int get totalCaloriesToday =>
      _meals.fold(0, (sum, item) => sum + item.calories);

  int get totalProteinToday =>
      _meals.fold(0, (sum, item) => sum + item.proteinGrams);

  int get totalCarbsToday =>
      _meals.fold(0, (sum, item) => sum + item.carbsGrams);

  int get totalFatsToday => _meals.fold(0, (sum, item) => sum + item.fatsGrams);

  Future<void> init() async {
    _isLoading = true;
    notifyListeners();

    _workouts = await _db.getWorkouts();
    _meals = await _db.getMeals();
    _sessions = await _db.getScheduledSessions();
    _weightHistory = await _db.getWeightHistory();
    _profile = await _db.getProfile();

    _isLoading = false;
    notifyListeners();
  }

  Workout? findWorkoutById(String id) {
    try {
      return _workouts.firstWhere((w) => w.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<void> toggleFavorite(String workoutId) async {
    final index = _workouts.indexWhere((w) => w.id == workoutId);
    if (index == -1) return;
    final current = _workouts[index];
    _workouts[index] = current.copyWith(isFavorite: !current.isFavorite);
    await _db.saveWorkouts(_workouts);
    notifyListeners();
  }

  Future<void> addWorkout(Workout workout) async {
    _workouts = [workout, ..._workouts];
    await _db.saveWorkouts(_workouts);
    notifyListeners();
  }

  Future<void> updateWorkout(Workout updated) async {
    final index = _workouts.indexWhere((w) => w.id == updated.id);
    if (index == -1) return;
    _workouts[index] = updated;
    await _db.saveWorkouts(_workouts);
    notifyListeners();
  }

  Future<void> deleteWorkout(String workoutId) async {
    _workouts = _workouts.where((w) => w.id != workoutId).toList();
    await _db.saveWorkouts(_workouts);
    notifyListeners();
  }

  Future<void> completeWorkoutSession(Workout workout) async {
    _weeklyCompletedCount += 1;
    _profile = _profile.copyWith(
      completedSessionsCount: _profile.completedSessionsCount + 1,
    );
    await _db.saveProfile(_profile);
    notifyListeners();
  }

  Future<void> addMeal(Meal meal) async {
    _meals = [meal, ..._meals];
    await _db.saveMeals(_meals);
    notifyListeners();
  }

  Future<void> updateMeal(Meal updated) async {
    final index = _meals.indexWhere((m) => m.id == updated.id);
    if (index == -1) return;
    _meals[index] = updated;
    await _db.saveMeals(_meals);
    notifyListeners();
  }

  Future<void> deleteMeal(String mealId) async {
    _meals = _meals.where((m) => m.id != mealId).toList();
    await _db.saveMeals(_meals);
    notifyListeners();
  }

  List<ScheduledSession> sessionsForDay(DateTime day) {
    return _sessions.where((s) {
      return s.date.year == day.year &&
          s.date.month == day.month &&
          s.date.day == day.day;
    }).toList();
  }

  Future<void> addScheduledSession(ScheduledSession session) async {
    _sessions = [..._sessions, session];
    await _db.saveScheduledSessions(_sessions);
    notifyListeners();
  }

  Future<void> deleteScheduledSession(String sessionId) async {
    _sessions = _sessions.where((s) => s.id != sessionId).toList();
    await _db.saveScheduledSessions(_sessions);
    notifyListeners();
  }

  Future<void> recordWeight(double weightKg) async {
    _weightHistory = [..._weightHistory, weightKg];
    _profile = _profile.copyWith(currentWeightKg: weightKg);
    await _db.saveWeightHistory(_weightHistory);
    await _db.saveProfile(_profile);
    notifyListeners();
  }

  Future<void> updateProfile(UserProfile updated) async {
    _profile = updated;
    await _db.saveProfile(_profile);
    notifyListeners();
  }
}
