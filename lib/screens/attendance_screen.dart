import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../models/attendance_record.dart';
import '../utils/app_theme.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  String _filter = 'All';
  final _filters = ['All', 'Present', 'Absent', 'Late', 'Excused'];

  @override
  Widget build(BuildContext context) {
    final records = SampleData.attendanceRecords;
    final filtered = _filter == 'All'
        ? records
        : records.where((r) => r.statusLabel == _filter).toList();

    final present = records.where(
      (r) => r.status == AttendanceStatus.present || r.status == AttendanceStatus.late,
    ).length;
    final pct = records.isEmpty ? 0.0 : (present / records.length) * 100;

    // Subject-wise breakdown
    final subjectMap = <String, List<AttendanceRecord>>{};
    for (final r in records) {
      subjectMap.putIfAbsent(r.subjectName, () => []).add(r);
    }

    return Scaffold(
      appBar: AppBar(title: const Text('My Attendance')),
      body: ListView(
        key: const PageStorageKey('attendance_list'),
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
        children: [
          // ─── Overall Stat Card ───
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppTheme.surfaceColor,
              borderRadius: BorderRadius.circular(AppTheme.radiusLg),
              boxShadow: AppTheme.cardShadow,
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 80,
                  height: 80,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      CircularProgressIndicator(
                        value: pct / 100,
                        strokeWidth: 8,
                        backgroundColor: AppTheme.dividerColor,
                        valueColor: AlwaysStoppedAnimation(
                          pct >= 75 ? AppTheme.successColor : AppTheme.errorColor,
                        ),
                        strokeCap: StrokeCap.round,
                      ),
                      Center(
                        child: Text(
                          '${pct.toStringAsFixed(0)}%',
                          style: const TextStyle(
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
                        'Overall Attendance',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '$present of ${records.length} classes attended',
                        style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        pct >= 75 ? 'Good standing ✓' : 'Below minimum ⚠',
                        style: TextStyle(
                          color: pct >= 75 ? AppTheme.successColor : AppTheme.errorColor,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Minimum 75% required by school policy',
                        style: TextStyle(
                          color: AppTheme.textSecondary,
                          fontSize: 11,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // ─── Subject-wise Breakdown ───
          const Text(
            'Subject-wise',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.textPrimary),
          ),
          const SizedBox(height: 12),

          ...subjectMap.entries.toList().asMap().entries.map((mapEntry) {
            final i = mapEntry.key;
            final subj = mapEntry.value.key;
            final recs = mapEntry.value.value;
            final subjPresent = recs.where(
              (r) => r.status == AttendanceStatus.present || r.status == AttendanceStatus.late,
            ).length;
            final subjPct = recs.isEmpty ? 0.0 : (subjPresent / recs.length) * 100;
            final color = AppTheme.subjectColor(i);

            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.surfaceColor,
                  borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                  boxShadow: AppTheme.softShadow,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(subj, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                        ),
                        Text(
                          '$subjPresent/${recs.length}',
                          style: const TextStyle(fontSize: 13, color: AppTheme.textSecondary),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '${subjPct.toStringAsFixed(0)}%',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: subjPct >= 75 ? AppTheme.successColor : AppTheme.errorColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: subjPct / 100,
                        minHeight: 6,
                        backgroundColor: AppTheme.dividerColor,
                        valueColor: AlwaysStoppedAnimation(color),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),

          const SizedBox(height: 24),

          // ─── Filter Chips ───
          const Text(
            'Daily Records',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.textPrimary),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: _filters.map((f) {
              final selected = _filter == f;
              return FilterChip(
                label: Text(f),
                selected: selected,
                onSelected: (_) => setState(() => _filter = f),
                selectedColor: AppTheme.primaryColor.withAlpha(25),
                checkmarkColor: AppTheme.primaryColor,
                labelStyle: TextStyle(
                  fontSize: 13,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                  color: selected ? AppTheme.primaryColor : AppTheme.textSecondary,
                ),
                side: BorderSide(
                  color: selected ? AppTheme.primaryColor : AppTheme.dividerColor,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppTheme.radiusRound),
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 16),

          // ─── Records List ───
          if (filtered.isEmpty)
            const Padding(
              padding: EdgeInsets.all(24),
              child: Center(
                child: Text('No records found', style: TextStyle(color: AppTheme.textSecondary)),
              ),
            )
          else
            ...filtered.map(
              (r) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceColor,
                    borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                    boxShadow: AppTheme.softShadow,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: _statusColor(r.status).withAlpha(18),
                          borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                        ),
                        child: Icon(_statusIcon(r.status), color: _statusColor(r.status), size: 18),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(r.subjectName, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                            const SizedBox(height: 2),
                            Text(
                              '${r.date.day}/${r.date.month}/${r.date.year}',
                              style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: _statusColor(r.status).withAlpha(18),
                          borderRadius: BorderRadius.circular(AppTheme.radiusRound),
                        ),
                        child: Text(
                          r.statusLabel,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: _statusColor(r.status),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Color _statusColor(AttendanceStatus s) {
    return switch (s) {
      AttendanceStatus.present => AppTheme.successColor,
      AttendanceStatus.absent => AppTheme.errorColor,
      AttendanceStatus.late => AppTheme.warningColor,
      AttendanceStatus.excused => AppTheme.primaryColor,
    };
  }

  IconData _statusIcon(AttendanceStatus s) {
    return switch (s) {
      AttendanceStatus.present => Icons.check_circle_outline,
      AttendanceStatus.absent => Icons.cancel_outlined,
      AttendanceStatus.late => Icons.schedule_rounded,
      AttendanceStatus.excused => Icons.info_outline,
    };
  }
}
