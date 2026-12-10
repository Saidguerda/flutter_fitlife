import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'providers/fitlife_provider.dart';
import 'screens/main_navigation.dart';

void main() {
  runApp(const FitLifeApp());
}

class FitLifeApp extends StatelessWidget {
  const FitLifeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<FitLifeProvider>(
      create: (_) => FitLifeProvider()..init(),
      child: MaterialApp(
        title: 'FitLife',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        home: const MainNavigationScreen(),
      ),
    );
  }
}
