import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../models/grade_record.dart';
import '../utils/app_theme.dart';

class GradesScreen extends StatefulWidget {
  const GradesScreen({super.key});

  @override
  State<GradesScreen> createState() => _GradesScreenState();
}

class _GradesScreenState extends State<GradesScreen> {
  String _selectedExam = 'All';

  @override
  Widget build(BuildContext context) {
    final grades = SampleData.gradeRecords;
    final exams = ['All', ...{for (final g in grades) g.examName}];
    final filtered = _selectedExam == 'All'
        ? grades
        : grades.where((g) => g.examName == _selectedExam).toList();

    // Compute overall stats
    final overallAvg = grades.isEmpty
        ? 0.0
        : grades.map((g) => g.percentage).reduce((a, b) => a + b) / grades.length;

    final highestGrade = grades.isEmpty
        ? null
        : grades.reduce((a, b) => a.percentage > b.percentage ? a : b);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Grades'),
        automaticallyImplyLeading: false,
      ),
      body: ListView(
        key: const PageStorageKey('grades_list'),
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
        children: [
          // ─── Summary Card ───
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppTheme.primaryColor, AppTheme.primaryLight],
              ),
              borderRadius: BorderRadius.circular(AppTheme.radiusLg),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primaryColor.withAlpha(40),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              children: [
                // Overall Percentage
                SizedBox(
                  width: 80,
                  height: 80,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      CircularProgressIndicator(
                        value: overallAvg / 100,
                        strokeWidth: 8,
                        backgroundColor: Colors.white.withAlpha(30),
                        valueColor: const AlwaysStoppedAnimation(Colors.white),
                        strokeCap: StrokeCap.round,
                      ),
                      Center(
                        child: Text(
                          '${overallAvg.toStringAsFixed(0)}%',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Overall Average',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      const SizedBox(height: 8),
                      if (highestGrade != null)
                        Text(
                          'Best: ${highestGrade.subjectName} (${highestGrade.percentage.toStringAsFixed(0)}%)',
                          style: TextStyle(color: Colors.white.withAlpha(200), fontSize: 13),
                        ),
                      const SizedBox(height: 4),
                      Text(
                        '${grades.length} exams recorded',
                        style: TextStyle(color: Colors.white.withAlpha(180), fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // ─── Exam Filter ───
          SizedBox(
            height: 36,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: exams.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final exam = exams.elementAt(index);
                final selected = _selectedExam == exam;
                return FilterChip(
                  label: Text(exam),
                  selected: selected,
                  onSelected: (_) => setState(() => _selectedExam = exam),
                  selectedColor: AppTheme.primaryColor.withAlpha(25),
                  checkmarkColor: AppTheme.primaryColor,
                  labelStyle: TextStyle(
                    fontSize: 12,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                    color: selected ? AppTheme.primaryColor : AppTheme.textSecondary,
                  ),
                  side: BorderSide(
                    color: selected ? AppTheme.primaryColor : AppTheme.dividerColor,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppTheme.radiusRound),
                  ),
                  padding: EdgeInsets.zero,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  visualDensity: VisualDensity.compact,
                );
              },
            ),
          ),

          // ─── Performance Legend ───
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withAlpha(8),
              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _legendDot('90%+', AppTheme.successColor),
                _legendDot('75-89%', AppTheme.primaryColor),
                _legendDot('60-74%', AppTheme.warningColor),
                _legendDot('<60%', AppTheme.errorColor),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // ─── Grade Cards ───
          if (filtered.isEmpty)
            const Padding(
              padding: EdgeInsets.all(32),
              child: Center(
                child: Text('No grades found', style: TextStyle(color: AppTheme.textSecondary)),
              ),
            )
          else
            ...filtered.asMap().entries.map((mapEntry) {
              final i = mapEntry.key;
              final g = mapEntry.value;
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _GradeCard(grade: g, index: i),
              );
            }),
        ],
      ),
    );
  }
}

class _GradeCard extends StatelessWidget {
  final GradeRecord grade;
  final int index;

  const _GradeCard({required this.grade, required this.index});

  @override
  Widget build(BuildContext context) {
    final color = AppTheme.subjectColor(
      SampleData.subjects.indexWhere((s) => s.name == grade.subjectName).clamp(0, 7),
    );
    final pct = grade.percentage;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        boxShadow: AppTheme.softShadow,
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color.withAlpha(18),
                  borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                ),
                child: Center(
                  child: Text(
                    grade.grade,
                    style: TextStyle(fontWeight: FontWeight.bold, color: color, fontSize: 14),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      grade.subjectName,
                      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      grade.examName,
                      style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${grade.marksObtained.toInt()}/${grade.totalMarks.toInt()}',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Text(
                    '${pct.toStringAsFixed(0)}%',
                    style: TextStyle(
                      fontSize: 13,
                      color: _gradeColor(pct),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: pct / 100,
              minHeight: 6,
              backgroundColor: AppTheme.dividerColor,
              valueColor: AlwaysStoppedAnimation(color),
            ),
          ),
        ],
      ),
    );
  }

  Color _gradeColor(double pct) {
    if (pct >= 90) return AppTheme.successColor;
    if (pct >= 75) return AppTheme.primaryColor;
    if (pct >= 60) return AppTheme.warningColor;
    return AppTheme.errorColor;
  }
}

Widget _legendDot(String label, Color color) {
  return Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: 12,
        height: 12,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
      const SizedBox(height: 4),
      Text(label, style: const TextStyle(fontSize: 10, color: AppTheme.textSecondary)),
    ],
  );
}
