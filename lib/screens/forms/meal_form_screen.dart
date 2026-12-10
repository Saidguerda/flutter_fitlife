import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../models/meal.dart';
import '../../providers/fitlife_provider.dart';

class MealFormScreen extends StatefulWidget {
  final Meal? meal;

  const MealFormScreen({super.key, this.meal});

  @override
  State<MealFormScreen> createState() => _MealFormScreenState();
}

class _MealFormScreenState extends State<MealFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _selectedMealType;
  late final TextEditingController _descriptionController;
  late final TextEditingController _caloriesController;
  late final TextEditingController _proteinController;
  late final TextEditingController _carbsController;
  late final TextEditingController _fatsController;

  final List<String> _mealTypes = const [
    'Petit-déjeuner',
    'Déjeuner',
    'Collation',
    'Dîner',
  ];

  @override
  void initState() {
    super.initState();
    final existing = widget.meal;
    _selectedMealType = existing?.mealType ?? 'Déjeuner';
    _descriptionController = TextEditingController(
      text: existing?.description ?? '',
    );
    _caloriesController = TextEditingController(
      text: existing != null ? existing.calories.toString() : '500',
    );
    _proteinController = TextEditingController(
      text: existing != null ? existing.proteinGrams.toString() : '35',
    );
    _carbsController = TextEditingController(
      text: existing != null ? existing.carbsGrams.toString() : '50',
    );
    _fatsController = TextEditingController(
      text: existing != null ? existing.fatsGrams.toString() : '15',
    );
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    _caloriesController.dispose();
    _proteinController.dispose();
    _carbsController.dispose();
    _fatsController.dispose();
    super.dispose();
  }

  Future<void> _saveMeal() async {
    if (!_formKey.currentState!.validate()) return;

    final description = _descriptionController.text.trim();
    final calories = int.tryParse(_caloriesController.text.trim()) ?? 0;
    final protein = int.tryParse(_proteinController.text.trim()) ?? 0;
    final carbs = int.tryParse(_carbsController.text.trim()) ?? 0;
    final fats = int.tryParse(_fatsController.text.trim()) ?? 0;

    final provider = context.read<FitLifeProvider>();

    if (widget.meal != null) {
      final updated = widget.meal!.copyWith(
        mealType: _selectedMealType,
        description: description,
        calories: calories,
        proteinGrams: protein,
        carbsGrams: carbs,
        fatsGrams: fats,
      );
      await provider.updateMeal(updated);
    } else {
      final created = Meal(
        id: 'm_${DateTime.now().millisecondsSinceEpoch}',
        mealType: _selectedMealType,
        description: description,
        calories: calories,
        proteinGrams: protein,
        carbsGrams: carbs,
        fatsGrams: fats,
      );
      await provider.addMeal(created);
    }

    if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.meal != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Modifier le repas' : 'Ajouter un repas'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              'Type de repas',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 6),
            DropdownButtonFormField<String>(
              initialValue: _selectedMealType,
              dropdownColor: AppColors.surfaceLight,
              items: _mealTypes
                  .map(
                    (type) => DropdownMenuItem(value: type, child: Text(type)),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() => _selectedMealType = value);
                }
              },
            ),
            const SizedBox(height: 14),
            const Text(
              'Description',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 6),
            TextFormField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                hintText: 'Ex. Saumon, quinoa et légumes verts',
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Veuillez saisir une description.';
                }
                return null;
              },
            ),
            const SizedBox(height: 14),
            const Text(
              'Calories (kcal)',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 6),
            TextFormField(
              controller: _caloriesController,
              keyboardType: TextInputType.number,
              validator: (value) {
                final parsed = int.tryParse(value?.trim() ?? '');
                if (parsed == null || parsed < 0) {
                  return 'Valeur invalide.';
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
                        'Protéines (g)',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      TextFormField(
                        controller: _proteinController,
                        keyboardType: TextInputType.number,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Glucides (g)',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      TextFormField(
                        controller: _carbsController,
                        keyboardType: TextInputType.number,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Lipides (g)',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      TextFormField(
                        controller: _fatsController,
                        keyboardType: TextInputType.number,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 22),
            ElevatedButton(
              onPressed: _saveMeal,
              child: Text(isEditing ? 'Enregistrer' : 'Ajouter le repas'),
            ),
          ],
        ),
      ),
    );
  }
}
