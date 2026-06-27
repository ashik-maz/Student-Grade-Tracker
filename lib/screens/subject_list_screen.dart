import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/grade_provider.dart';
import '../theme/app_theme.dart';
import '../models/subject.dart';

class SubjectListScreen extends StatelessWidget {
  const SubjectListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final gradeProvider = Provider.of<GradeProvider>(context);
    final subjects = gradeProvider.subjects;
    final theme = Theme.of(context);
    final customTheme = theme.extension<GradeThemeExtension>()!;

    if (subjects.isEmpty) {
      return Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withOpacityCompatible(0.08),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.library_books_rounded,
                    size: 80,
                    color: theme.colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'No Subjects Yet',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'You haven\'t added any subjects to track. Add your first subject to view results!',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.textTheme.bodyMedium?.color?.withOpacityCompatible(0.8),
                  ),
                ),
                const SizedBox(height: 32),
                ElevatedButton.icon(
                  onPressed: () {
                    gradeProvider.setCurrentIndex(
                      0,
                    ); // Switch to Add Subject screen
                  },
                  icon: const Icon(Icons.add_rounded),
                  label: const Text('Add First Subject'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.colorScheme.primary,
                    foregroundColor: theme.colorScheme.onPrimary,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Registered Courses',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withOpacityCompatible(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${subjects.length} Total',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            itemCount: subjects.length,
            itemBuilder: (context, index) {
              final subject = subjects[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: _buildDismissibleCard(
                  context,
                  subject,
                  index,
                  gradeProvider,
                  theme,
                  customTheme,
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildDismissibleCard(
    BuildContext context,
    Subject subject,
    int index,
    GradeProvider provider,
    ThemeData theme,
    GradeThemeExtension customTheme,
  ) {
    return Dismissible(
      key: ValueKey(subject),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        decoration: BoxDecoration(
          color: theme.colorScheme.error,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              'Delete',
              style: TextStyle(
                color: theme.colorScheme.onError,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              Icons.delete_sweep_rounded,
              color: theme.colorScheme.onError,
              size: 28,
            ),
          ],
        ),
      ),
      onDismissed: (direction) {
        // Remove from provider (zero setState calls!)
        provider.removeSubject(index);

        // Show a custom deleted SnackBar with an Undo option
        ScaffoldMessenger.of(context).clearSnackBars();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Removed "${subject.name}"',
              style: TextStyle(
                color: theme.colorScheme.onError,
                fontWeight: FontWeight.w600,
              ),
            ),
            backgroundColor: theme.colorScheme.error,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            action: SnackBarAction(
              label: 'UNDO',
              textColor: theme.colorScheme.onError,
              onPressed: () {
                provider.addSubject(subject.name, subject.mark);
              },
            ),
          ),
        );
      },
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              // Decorative icon container
              Container(
                height: 52,
                width: 52,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withOpacityCompatible(0.08),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  Icons.assignment_outlined,
                  color: theme.colorScheme.primary,
                ),
              ),
              const SizedBox(width: 16),

              // Subject name and mark details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      subject.name,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Score: ${subject.mark.toStringAsFixed(1)} / 100',
                      style: theme.textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),

              // Grade badge (fully custom color pulled from Theme)
              _buildGradeBadge(subject.grade, customTheme),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGradeBadge(String grade, GradeThemeExtension customTheme) {
    Color badgeColor;
    switch (grade) {
      case 'A':
        badgeColor = customTheme.gradeA ?? Colors.green;
        break;
      case 'B':
        badgeColor = customTheme.gradeB ?? Colors.blue;
        break;
      case 'C':
        badgeColor = customTheme.gradeC ?? Colors.orange;
        break;
      default:
        badgeColor = customTheme.gradeF ?? Colors.red;
    }

    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: badgeColor.withOpacityCompatible(0.12),
        shape: BoxShape.circle,
        border: Border.all(color: badgeColor.withOpacityCompatible(0.4), width: 1.5),
      ),
      child: Center(
        child: Text(
          grade,
          style: TextStyle(
            color: badgeColor,
            fontWeight: FontWeight.w900,
            fontSize: 18,
          ),
        ),
      ),
    );
  }
}
