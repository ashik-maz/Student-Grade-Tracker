import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/grade_provider.dart';
import '../screens/add_subject_screen.dart';
import '../screens/subject_list_screen.dart';
import '../screens/summary_screen.dart';

class DashboardShell extends StatelessWidget {
  const DashboardShell({super.key});

  static const List<String> _titles = [
    'Add Subject',
    'Subject List',
    'Result Summary',
  ];

  static const List<Widget> _screens = [
    AddSubjectScreen(),
    SubjectListScreen(),
    SummaryScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    // Access GradeProvider
    final gradeProvider = Provider.of<GradeProvider>(context);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _titles[gradeProvider.currentIndex],
          style: theme.textTheme.titleLarge,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: IconButton(
              tooltip: 'Toggle Theme',
              icon: AnimatedSwitcher(
                duration: const Duration(milliseconds: 350),
                transitionBuilder: (Widget child, Animation<double> animation) {
                  return RotationTransition(
                    turns: animation,
                    child: FadeTransition(opacity: animation, child: child),
                  );
                },
                child: gradeProvider.themeMode == ThemeMode.dark
                    ? Icon(
                        Icons.light_mode_rounded,
                        key: const ValueKey('light_mode'),
                        color: theme.colorScheme.secondary,
                      )
                    : Icon(
                        Icons.dark_mode_rounded,
                        key: const ValueKey('dark_mode'),
                        color: theme.colorScheme.primary,
                      ),
              ),
              onPressed: gradeProvider.toggleTheme,
            ),
          ),
        ],
      ),
      body: IndexedStack(index: gradeProvider.currentIndex, children: _screens),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha((0.08 * 255).round()),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: gradeProvider.currentIndex,
          onTap: gradeProvider.setCurrentIndex,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.add_circle_outline_rounded),
              activeIcon: Icon(Icons.add_circle_rounded),
              label: 'Add Subject',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.format_list_bulleted_rounded),
              activeIcon: Icon(Icons.list_alt_rounded),
              label: 'Subjects',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.analytics_outlined),
              activeIcon: Icon(Icons.analytics_rounded),
              label: 'Summary',
            ),
          ],
        ),
      ),
    );
  }
}
