import 'package:flutter/material.dart';
import '../models/subject.dart';

class GradeProvider with ChangeNotifier {
  final List<Subject> _subjects = [];
  ThemeMode _themeMode =
      ThemeMode.dark; // Default to dark theme for a premium starting aesthetic
  int _currentIndex = 0; // State for BottomNavigationBar to avoid setState

  List<Subject> get subjects => List.unmodifiable(_subjects);
  ThemeMode get themeMode => _themeMode;
  int get currentIndex => _currentIndex;

  /// Set the active tab index for the bottom navigation bar
  void setCurrentIndex(int index) {
    _currentIndex = index;
    notifyListeners();
  }

  /// Toggle between light and dark themes
  void toggleTheme() {
    _themeMode = _themeMode == ThemeMode.dark
        ? ThemeMode.light
        : ThemeMode.dark;
    notifyListeners();
  }

  /// Add a new subject
  void addSubject(String name, double mark) {
    _subjects.add(Subject(name: name, mark: mark));
    notifyListeners();
  }

  /// Remove a subject at a specific index
  void removeSubject(int index) {
    if (index >= 0 && index < _subjects.length) {
      _subjects.removeAt(index);
      notifyListeners();
    }
  }

  /// Getter for the total number of subjects
  int get totalSubjects => _subjects.length;

  /// Getter for the number of passing subjects (Grade C or better, i.e., mark >= 50)
  /// Demonstrates the usage of the .where() method
  int get passingSubjectsCount {
    return _subjects.where((subject) => subject.mark >= 50.0).length;
  }

  /// Getter for the passing rate percentage
  double get passingRate {
    if (_subjects.isEmpty) return 0.0;
    return (passingSubjectsCount / _subjects.length) * 100;
  }

  /// Getter for the average mark of all subjects
  /// Demonstrates the usage of the .map() and .fold() methods
  double get averageMark {
    if (_subjects.isEmpty) return 0.0;
    final totalMarks = _subjects
        .map((s) => s.mark)
        .fold(0.0, (sum, mark) => sum + mark);
    return totalMarks / _subjects.length;
  }

  /// Getter for the overall letter grade based on the average mark
  String get overallGrade {
    if (_subjects.isEmpty) return 'N/A';
    final avg = averageMark;
    if (avg >= 80.0) {
      return 'A';
    } else if (avg >= 65.0) {
      return 'B';
    } else if (avg >= 50.0) {
      return 'C';
    } else {
      return 'F';
    }
  }
}
