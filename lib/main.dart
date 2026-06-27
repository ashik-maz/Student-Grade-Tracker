import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/grade_provider.dart';
import 'theme/app_theme.dart';
import 'widgets/dashboard_shell.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => GradeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Watch GradeProvider to update the theme dynamically
    final gradeProvider = Provider.of<GradeProvider>(context);

    return MaterialApp(
      title: 'Student Grade Tracker',
      debugShowCheckedModeBanner: false,
      themeMode: gradeProvider.themeMode,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      home: const DashboardShell(),
    );
  }
}
