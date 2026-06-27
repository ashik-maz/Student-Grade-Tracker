import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/grade_provider.dart';
import '../theme/app_theme.dart';

class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final gradeProvider = Provider.of<GradeProvider>(context);
    final theme = Theme.of(context);
    final customTheme = theme.extension<GradeThemeExtension>()!;
    final subjects = gradeProvider.subjects;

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
                    color: theme.colorScheme.secondary.withOpacityCompatible(0.08),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.insights_rounded,
                    size: 80,
                    color: theme.colorScheme.secondary,
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'No Analytics Yet',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Add grades in the Add Subject screen to generate your performance dashboard!',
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
                  label: const Text('Add Subject Now'),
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

    // Determine current overall color scheme based on grade
    final overallGrade = gradeProvider.overallGrade;
    final avgMark = gradeProvider.averageMark;
    Color gradeColor;
    switch (overallGrade) {
      case 'A':
        gradeColor = customTheme.gradeA ?? Colors.green;
        break;
      case 'B':
        gradeColor = customTheme.gradeB ?? Colors.blue;
        break;
      case 'C':
        gradeColor = customTheme.gradeC ?? Colors.orange;
        break;
      default:
        gradeColor = customTheme.gradeF ?? Colors.red;
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Text(
            'Performance Overview',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),

          // Main Visual Circular Gauge
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
              width: double.infinity,
              decoration: BoxDecoration(
                color: customTheme.cardBackground,
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: customTheme.shadowColor ?? Colors.black12,
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
                border: Border.all(
                  color: (customTheme.formBorderColor ?? theme.dividerColor)
                      .withOpacityCompatible(0.5),
                  width: 1,
                ),
              ),
              child: Column(
                children: [
                  SizedBox(
                    height: 180,
                    width: 180,
                    child: CustomPaint(
                      painter: SummaryRingPainter(
                        percentage: avgMark / 100,
                        trackColor:
                            customTheme.progressTrack ?? Colors.grey.shade800,
                        progressColor: gradeColor,
                        strokeWidth: 16,
                      ),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '${avgMark.toStringAsFixed(1)}%',
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontSize: 32,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Average Score',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Overall Status:',
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: gradeColor.withOpacityCompatible(0.12),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: gradeColor.withOpacityCompatible(0.4),
                            width: 1.5,
                          ),
                        ),
                        child: Text(
                          'GRADE $overallGrade',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: gradeColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 28),

          // Grid list of key performance metrics
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1.25,
            children: [
              _buildStatsCard(
                theme: theme,
                customTheme: customTheme,
                icon: Icons.bookmark_added_rounded,
                iconColor: theme.colorScheme.primary,
                title: 'Total Subjects',
                value: '${gradeProvider.totalSubjects}',
              ),
              _buildStatsCard(
                theme: theme,
                customTheme: customTheme,
                icon: Icons.check_circle_rounded,
                iconColor: customTheme.gradeA ?? Colors.green,
                title: 'Passed Subjects',
                value:
                    '${gradeProvider.passingSubjectsCount} / ${gradeProvider.totalSubjects}',
                subtitle: 'Passing: ≥50 Marks',
              ),
              _buildStatsCard(
                theme: theme,
                customTheme: customTheme,
                icon: Icons.grade_rounded,
                iconColor: gradeColor,
                title: 'Overall Grade',
                value: overallGrade,
              ),
              _buildStatsCard(
                theme: theme,
                customTheme: customTheme,
                icon: Icons.analytics_rounded,
                iconColor: theme.colorScheme.secondary,
                title: 'Passing Rate',
                value: '${gradeProvider.passingRate.toStringAsFixed(0)}%',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatsCard({
    required ThemeData theme,
    required GradeThemeExtension customTheme,
    required IconData icon,
    required Color iconColor,
    required String title,
    required String value,
    String? subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: customTheme.statsCardBackground,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: (customTheme.formBorderColor ?? theme.dividerColor)
              .withOpacityCompatible(0.5),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: iconColor, size: 24),
              if (subtitle != null)
                Text(
                  subtitle,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w900,
                  fontSize: 22,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                title,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Custom Painter to draw a clean circular gauge for the average marks.
class SummaryRingPainter extends CustomPainter {
  final double percentage; // Expects value from 0.0 to 1.0
  final Color trackColor;
  final Color progressColor;
  final double strokeWidth;

  SummaryRingPainter({
    required this.percentage,
    required this.trackColor,
    required this.progressColor,
    this.strokeWidth = 14,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    // Draw background track
    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, trackPaint);

    // Draw progress arc
    if (percentage > 0) {
      final progressPaint = Paint()
        ..color = progressColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round;

      // Map progress from top (12 o'clock position)
      final double sweepAngle = 2 * 3.1415926535 * percentage;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -3.1415926535 / 2, // -90 degrees in radians
        sweepAngle,
        false,
        progressPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant SummaryRingPainter oldDelegate) {
    return oldDelegate.percentage != percentage ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.progressColor != progressColor ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
