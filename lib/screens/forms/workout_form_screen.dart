import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../models/exercise.dart';
import '../../models/workout.dart';
import '../../providers/fitlife_provider.dart';

class WorkoutFormScreen extends StatefulWidget {
  final Workout? workout;

  const WorkoutFormScreen({super.key, this.workout});

  @override
  State<WorkoutFormScreen> createState() => _WorkoutFormScreenState();
}

class _WorkoutFormScreenState extends State<WorkoutFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _durationController;
  late String _selectedCategory;
  late String _selectedLevel;
  late List<_ExerciseDraft> _exerciseDrafts;

  final List<String> _categories = const [
    'Haut du corps',
    'Bas du corps',
    'Full body',
    'Cardio',
  ];

  final List<String> _levels = const ['Débutant', 'Intermédiaire', 'Avancé'];

  @override
  void initState() {
    super.initState();
    final existing = widget.workout;
    _titleController = TextEditingController(text: existing?.title ?? '');
    _durationController = TextEditingController(
      text: existing != null ? existing.durationMinutes.toString() : '45',
    );
    _selectedCategory = existing?.category ?? 'Haut du corps';
    _selectedLevel = existing?.level ?? 'Intermédiaire';

    if (existing != null && existing.exercises.isNotEmpty) {
      _exerciseDrafts = existing.exercises
          .map(
            (e) => _ExerciseDraft(
              nameController: TextEditingController(text: e.name),
              setsRepsController: TextEditingController(text: e.setsRepsLabel),
            ),
          )
          .toList();
    } else {
      _exerciseDrafts = [
        _ExerciseDraft(
          nameController: TextEditingController(),
          setsRepsController: TextEditingController(text: '3 × 12 reps'),
        ),
      ];
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _durationController.dispose();
    for (final draft in _exerciseDrafts) {
      draft.dispose();
    }
    super.dispose();
  }

  void _addExerciseRow() {
    setState(() {
      _exerciseDrafts.add(
        _ExerciseDraft(
          nameController: TextEditingController(),
          setsRepsController: TextEditingController(text: '3 × 12 reps'),
        ),
      );
    });
  }

  void _removeExerciseRow(int index) {
    if (_exerciseDrafts.length <= 1) return;
    setState(() {
      final removed = _exerciseDrafts.removeAt(index);
      removed.dispose();
    });
  }

  Future<void> _saveWorkout() async {
    if (!_formKey.currentState!.validate()) return;

    final title = _titleController.text.trim();
    final duration = int.tryParse(_durationController.text.trim()) ?? 45;

    final exercises = _exerciseDrafts
        .map(
          (d) => Exercise(
            name: d.nameController.text.trim().isEmpty
                ? 'Exercice'
                : d.nameController.text.trim(),
            setsRepsLabel: d.setsRepsController.text.trim().isEmpty
                ? '3 × 10 reps'
                : d.setsRepsController.text.trim(),
          ),
        )
        .toList();

    final provider = context.read<FitLifeProvider>();

    if (widget.workout != null) {
      final updated = widget.workout!.copyWith(
        title: title,
        category: _selectedCategory,
        durationMinutes: duration,
        level: _selectedLevel,
        exercises: exercises,
      );
      await provider.updateWorkout(updated);
    } else {
      final created = Workout(
        id: 'w_${DateTime.now().millisecondsSinceEpoch}',
        title: title,
        category: _selectedCategory,
        durationMinutes: duration,
        level: _selectedLevel,
        isFavorite: false,
        exercises: exercises,
      );
      await provider.addWorkout(created);
    }

    if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.workout != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Modifier la séance' : 'Nouvelle séance'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              'Titre de la séance',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 6),
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(
                hintText: 'Ex. Pull - Dos & Biceps',
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Veuillez saisir un titre.';
                }
                return null;
              },
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Catégorie',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      DropdownButtonFormField<String>(
                        initialValue: _selectedCategory,
                        dropdownColor: AppColors.surfaceLight,
                        items: _categories
                            .map(
                              (cat) => DropdownMenuItem(
                                value: cat,
                                child: Text(cat),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setState(() => _selectedCategory = value);
                          }
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Niveau',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      DropdownButtonFormField<String>(
                        initialValue: _selectedLevel,
                        dropdownColor: AppColors.surfaceLight,
                        items: _levels
                            .map(
                              (lvl) => DropdownMenuItem(
                                value: lvl,
                                child: Text(lvl),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setState(() => _selectedLevel = value);
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            const Text(
              'Durée (minutes)',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 6),
            TextFormField(
              controller: _durationController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(hintText: '45'),
              validator: (value) {
                final parsed = int.tryParse(value?.trim() ?? '');
                if (parsed == null || parsed <= 0) {
                  return 'Durée invalide.';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Exercices',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                TextButton.icon(
                  onPressed: _addExerciseRow,
                  icon: const Icon(Icons.add, color: AppColors.primary),
                  label: const Text(
                    'Ajouter',
                    style: TextStyle(color: AppColors.primary),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ...List.generate(_exerciseDrafts.length, (index) {
              final draft = _exerciseDrafts[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: draft.nameController,
                            decoration: const InputDecoration(
                              hintText: 'Nom de l\'exercice',
                            ),
                          ),
                        ),
                        if (_exerciseDrafts.length > 1)
                          IconButton(
                            onPressed: () => _removeExerciseRow(index),
                            icon: const Icon(
                              Icons.remove_circle_outline,
                              color: AppColors.dangerText,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: draft.setsRepsController,
                      decoration: const InputDecoration(
                        hintText: 'Séries & répétitions (ex. 4 × 10 reps)',
                      ),
                    ),
                  ],
                ),
              );
            }),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _saveWorkout,
              child: Text(
                isEditing ? 'Enregistrer les modifications' : 'Créer la séance',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ExerciseDraft {
  final TextEditingController nameController;
  final TextEditingController setsRepsController;

  _ExerciseDraft({
    required this.nameController,
    required this.setsRepsController,
  });

  void dispose() {
    nameController.dispose();
    setsRepsController.dispose();
  }
}
