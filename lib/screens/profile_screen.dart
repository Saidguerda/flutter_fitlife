import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/theme/app_colors.dart';
import '../providers/fitlife_provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _targetWeightController;
  late final TextEditingController _caloriesGoalController;
  late final TextEditingController _proteinGoalController;
  late final TextEditingController _carbsGoalController;
  late final TextEditingController _fatsGoalController;
  late final TextEditingController _weeklyGoalController;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      final profile = context.read<FitLifeProvider>().profile;
      _nameController = TextEditingController(text: profile.fullName);
      _emailController = TextEditingController(text: profile.email);
      _targetWeightController = TextEditingController(
        text: profile.targetWeightKg.toString(),
      );
      _caloriesGoalController = TextEditingController(
        text: profile.dailyCalorieGoal.toString(),
      );
      _proteinGoalController = TextEditingController(
        text: profile.proteinGoalGrams.toString(),
      );
      _carbsGoalController = TextEditingController(
        text: profile.carbsGoalGrams.toString(),
      );
      _fatsGoalController = TextEditingController(
        text: profile.fatsGoalGrams.toString(),
      );
      _weeklyGoalController = TextEditingController(
        text: profile.weeklyWorkoutGoal.toString(),
      );
      _initialized = true;
    }
  }

  @override
  void dispose() {
    if (_initialized) {
      _nameController.dispose();
      _emailController.dispose();
      _targetWeightController.dispose();
      _caloriesGoalController.dispose();
      _proteinGoalController.dispose();
      _carbsGoalController.dispose();
      _fatsGoalController.dispose();
      _weeklyGoalController.dispose();
    }
    super.dispose();
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    final provider = context.read<FitLifeProvider>();
    final current = provider.profile;

    final updated = current.copyWith(
      fullName: _nameController.text.trim(),
      email: _emailController.text.trim(),
      targetWeightKg:
          double.tryParse(
            _targetWeightController.text.trim().replaceAll(',', '.'),
          ) ??
          current.targetWeightKg,
      dailyCalorieGoal:
          int.tryParse(_caloriesGoalController.text.trim()) ??
          current.dailyCalorieGoal,
      proteinGoalGrams:
          int.tryParse(_proteinGoalController.text.trim()) ??
          current.proteinGoalGrams,
      carbsGoalGrams:
          int.tryParse(_carbsGoalController.text.trim()) ??
          current.carbsGoalGrams,
      fatsGoalGrams:
          int.tryParse(_fatsGoalController.text.trim()) ??
          current.fatsGoalGrams,
      weeklyWorkoutGoal:
          int.tryParse(_weeklyGoalController.text.trim()) ??
          current.weeklyWorkoutGoal,
    );

    await provider.updateProfile(updated);

    if (mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Profil mis à jour !')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final profile = context.watch<FitLifeProvider>().profile;

    return Scaffold(
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const Text(
                'Profil & Objectifs',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Séances complétées au total',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    Text(
                      '${profile.completedSessionsCount}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Nom complet',
                style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 6),
              TextFormField(
                controller: _nameController,
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Nom requis' : null,
              ),
              const SizedBox(height: 12),
              const Text(
                'Adresse e-mail',
                style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 6),
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Poids cible (kg)',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        TextFormField(
                          controller: _targetWeightController,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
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
                          'Séances / semaine',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        TextFormField(
                          controller: _weeklyGoalController,
                          keyboardType: TextInputType.number,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Text(
                'Objectif calories / jour (kcal)',
                style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 6),
              TextFormField(
                controller: _caloriesGoalController,
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12),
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
                          controller: _proteinGoalController,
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
                          controller: _carbsGoalController,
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
                          controller: _fatsGoalController,
                          keyboardType: TextInputType.number,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              ElevatedButton(
                onPressed: _saveProfile,
                child: const Text('Enregistrer le profil'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
