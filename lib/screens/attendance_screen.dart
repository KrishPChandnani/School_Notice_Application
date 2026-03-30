import 'package:flutter/material.dart';
import '../utils/app_theme.dart';
import '../data/sample_data.dart';
import '../models/attendance_record.dart';

class AttendanceScreen extends StatelessWidget {
  const AttendanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final records = SampleData.attendanceRecords;
    final totalPresent = records.where((r) => r.status == AttendanceStatus.present).length;
    final totalAbsent = records.where((r) => r.status == AttendanceStatus.absent).length;
    final totalLate = records.where((r) => r.status == AttendanceStatus.late).length;
    final totalExcused = records.where((r) => r.status == AttendanceStatus.excused).length;
    final percentage = (totalPresent + totalLate) / records.length * 100;

    // Group by date
    final grouped = <String, List<AttendanceRecord>>{};
    for (final r in records) {
      final key = '${r.date.day}/${r.date.month}/${r.date.year}';
      grouped.putIfAbsent(key, () => []).add(r);
    }
    final dates = grouped.keys.toList();

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            automaticallyImplyLeading: false,
            title: const Text('Attendance'),
            backgroundColor: AppTheme.primaryColor,
            foregroundColor: Colors.white,
          ),
          // Summary
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Text(
                        'Overall Attendance',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: 120,
                        height: 120,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            CircularProgressIndicator(
                              value: percentage / 100,
                              strokeWidth: 10,
                              backgroundColor: Colors.grey.shade200,
                              color: percentage >= 75 ? AppTheme.successColor : AppTheme.errorColor,
                            ),
                            Center(
                              child: Text(
                                '${percentage.toStringAsFixed(1)}%',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: percentage >= 75 ? AppTheme.successColor : AppTheme.errorColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _AttendanceStat(label: 'Present', count: totalPresent, color: AppTheme.successColor),
                          _AttendanceStat(label: 'Absent', count: totalAbsent, color: AppTheme.errorColor),
                          _AttendanceStat(label: 'Late', count: totalLate, color: AppTheme.accentColor),
                          _AttendanceStat(label: 'Excused', count: totalExcused, color: AppTheme.textSecondary),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          // Daily records
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: Text('Daily Records', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final date = dates[index];
                final dayRecords = grouped[date]!;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(date, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                          const Divider(),
                          ...dayRecords.map((r) {
                            final statusColor = switch (r.status) {
                              AttendanceStatus.present => AppTheme.successColor,
                              AttendanceStatus.absent => AppTheme.errorColor,
                              AttendanceStatus.late => AppTheme.accentColor,
                              AttendanceStatus.excused => AppTheme.textSecondary,
                            };
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: Row(
                                children: [
                                  Expanded(child: Text(r.subjectName)),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: statusColor.withAlpha(25),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      r.statusLabel,
                                      style: TextStyle(color: statusColor, fontSize: 12, fontWeight: FontWeight.w600),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                );
              },
              childCount: dates.length,
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 16)),
        ],
      ),
    );
  }
}

class _AttendanceStat extends StatelessWidget {
  final String label;
  final int count;
  final Color color;

  const _AttendanceStat({required this.label, required this.count, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('$count', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color)),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
      ],
    );
  }
}
