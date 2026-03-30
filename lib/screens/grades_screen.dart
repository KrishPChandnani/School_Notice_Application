import 'package:flutter/material.dart';
import '../utils/app_theme.dart';
import '../data/sample_data.dart';
import '../models/grade_record.dart';

class GradesScreen extends StatelessWidget {
  const GradesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final records = SampleData.gradeRecords;

    // Group by exam
    final grouped = <String, List<GradeRecord>>{};
    for (final r in records) {
      grouped.putIfAbsent(r.examName, () => []).add(r);
    }
    final exams = grouped.keys.toList();

    // Compute overall average
    final totalObtained = records.fold<double>(0, (sum, r) => sum + r.marksObtained);
    final totalPossible = records.fold<double>(0, (sum, r) => sum + r.totalMarks);
    final overallPercentage = totalObtained / totalPossible * 100;

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            automaticallyImplyLeading: false,
            title: const Text('Grades & Results'),
            backgroundColor: AppTheme.primaryColor,
            foregroundColor: Colors.white,
          ),
          // Overall summary
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 80,
                        height: 80,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            CircularProgressIndicator(
                              value: overallPercentage / 100,
                              strokeWidth: 8,
                              backgroundColor: Colors.grey.shade200,
                              color: _gradeColor(overallPercentage),
                            ),
                            Center(
                              child: Text(
                                '${overallPercentage.toStringAsFixed(0)}%',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: _gradeColor(overallPercentage),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Overall Performance', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                            const SizedBox(height: 4),
                            Text(
                              '${totalObtained.toStringAsFixed(0)} / ${totalPossible.toStringAsFixed(0)} marks',
                              style: const TextStyle(color: AppTheme.textSecondary),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _gradeLabel(overallPercentage),
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: _gradeColor(overallPercentage),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          // Per-exam sections
          ...exams.expand((exam) {
            final examRecords = grouped[exam]!;
            return [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                  child: Text(exam, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                ),
              ),
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final r = examRecords[index];
                    final pct = r.percentage;
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Row(
                            children: [
                              // Subject icon
                              Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  color: _gradeColor(pct).withAlpha(25),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Center(
                                  child: Text(
                                    r.grade,
                                    style: TextStyle(fontWeight: FontWeight.bold, color: _gradeColor(pct), fontSize: 16),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(r.subjectName, style: const TextStyle(fontWeight: FontWeight.w600)),
                                    const SizedBox(height: 6),
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(4),
                                      child: LinearProgressIndicator(
                                        value: pct / 100,
                                        minHeight: 6,
                                        backgroundColor: Colors.grey.shade200,
                                        color: _gradeColor(pct),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 14),
                              Text(
                                '${r.marksObtained.toStringAsFixed(0)}/${r.totalMarks.toStringAsFixed(0)}',
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                  childCount: examRecords.length,
                ),
              ),
            ];
          }),
          const SliverToBoxAdapter(child: SizedBox(height: 16)),
        ],
      ),
    );
  }

  static Color _gradeColor(double percentage) {
    if (percentage >= 90) return AppTheme.successColor;
    if (percentage >= 75) return AppTheme.primaryColor;
    if (percentage >= 60) return AppTheme.accentColor;
    return AppTheme.errorColor;
  }

  static String _gradeLabel(double percentage) {
    if (percentage >= 90) return 'Excellent';
    if (percentage >= 75) return 'Very Good';
    if (percentage >= 60) return 'Good';
    return 'Needs Improvement';
  }
}
