import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../models/announcement.dart';
import '../models/timetable_entry.dart';
import '../models/attendance_record.dart';
import '../utils/app_theme.dart';
import 'notifications_screen.dart';
import 'announcements_screen.dart';
import 'attendance_screen.dart';

class StudentHomePage extends StatelessWidget {
  const StudentHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final student = SampleData.student;
    final todayClasses = _todayClasses();
    final stats = _computeStats();

    return Scaffold(
      appBar: AppBar(
        title: const Text('School App'),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: Badge(
              smallSize: 8,
              child: const Icon(Icons.notifications_outlined),
            ),
            onPressed: () => Navigator.push(
              context,
              AppTheme.slideRoute(const NotificationsScreen()),
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async => await Future.delayed(const Duration(seconds: 1)),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
          children: [
            // ─── Welcome Card ───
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundColor: Colors.white.withAlpha(40),
                        child: Text(
                          student.name.split(' ').map((w) => w[0]).take(2).join(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Hello, ${student.name.split(' ').first}! 👋',
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Class ${student.grade}-${student.section}  •  Roll #${student.rollNumber}',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.white.withAlpha(200),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ─── Quick Stats ───
            Row(
              children: [
                _StatCard(
                  label: 'Attendance',
                  value: '${stats['attendance']}%',
                  icon: Icons.check_circle_outline,
                  color: AppTheme.successColor,
                  onTap: () => Navigator.push(
                    context,
                    AppTheme.slideRoute(const AttendanceScreen()),
                  ),
                ),
                const SizedBox(width: 12),
                _StatCard(
                  label: 'Average',
                  value: '${stats['average']}%',
                  icon: Icons.trending_up_rounded,
                  color: AppTheme.primaryColor,
                ),
                const SizedBox(width: 12),
                _StatCard(
                  label: 'Today',
                  value: '${todayClasses.length}',
                  icon: Icons.class_rounded,
                  color: AppTheme.accentColor,
                ),
              ],
            ),

            const SizedBox(height: 28),

            // ─── Today's Classes ───
            _SectionHeader(
              title: "Today's Classes",
              subtitle: TimetableEntry.dayName(DateTime.now().weekday),
            ),
            const SizedBox(height: 12),

            if (todayClasses.isEmpty)
              Container(
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: AppTheme.surfaceColor,
                  borderRadius: BorderRadius.circular(AppTheme.radiusLg),
                  boxShadow: AppTheme.softShadow,
                ),
                child: const Column(
                  children: [
                    Icon(Icons.weekend_rounded, size: 40, color: AppTheme.textSecondary),
                    SizedBox(height: 12),
                    Text('No classes today!', style: TextStyle(color: AppTheme.textSecondary, fontSize: 15)),
                  ],
                ),
              )
            else
              ...todayClasses.asMap().entries.map((entry) {
                final i = entry.key;
                final c = entry.value;
                return Padding(
                  padding: EdgeInsets.only(bottom: i < todayClasses.length - 1 ? 10 : 0),
                  child: _ClassCard(entry: c, index: i),
                );
              }),

            const SizedBox(height: 28),

            // ─── Recent Announcements ───
            _SectionHeader(
              title: 'Recent Announcements',
              trailing: TextButton(
                onPressed: () => Navigator.push(
                  context,
                  AppTheme.slideRoute(const AnnouncementsScreen(canCreate: false)),
                ),
                child: const Text('See all', style: TextStyle(fontSize: 13)),
              ),
            ),
            const SizedBox(height: 12),

            ...SampleData.announcements.take(3).map(
              (a) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: GestureDetector(
                  onTap: () => _showAnnouncementDetail(context, a),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.surfaceColor,
                      borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                      boxShadow: AppTheme.softShadow,
                      border: a.isImportant
                          ? Border.all(color: AppTheme.errorColor.withAlpha(40))
                          : null,
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: (a.isImportant ? AppTheme.errorColor : AppTheme.primaryColor)
                                .withAlpha(18),
                            borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                          ),
                          child: Icon(
                            a.isImportant
                                ? Icons.priority_high_rounded
                                : Icons.campaign_outlined,
                            color: a.isImportant ? AppTheme.errorColor : AppTheme.primaryColor,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                a.title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${a.author}  •  ${_daysAgo(a.date)}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppTheme.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.chevron_right_rounded,
                          color: AppTheme.textSecondary,
                          size: 20,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<TimetableEntry> _todayClasses() {
    final today = DateTime.now().weekday;
    return SampleData.timetable.where((e) => e.dayOfWeek == today).toList();
  }

  Map<String, String> _computeStats() {
    final records = SampleData.attendanceRecords;
    final present = records.where(
      (r) => r.status == AttendanceStatus.present || r.status == AttendanceStatus.late,
    ).length;
    final attendancePct = records.isEmpty ? 0.0 : (present / records.length) * 100;

    final grades = SampleData.gradeRecords;
    final avg = grades.isEmpty
        ? 0.0
        : grades.map((g) => g.percentage).reduce((a, b) => a + b) / grades.length;

    return {
      'attendance': attendancePct.toStringAsFixed(1),
      'average': avg.toStringAsFixed(1),
    };
  }

  String _daysAgo(DateTime d) {
    final diff = DateTime.now().difference(d).inDays;
    if (diff == 0) return 'Today';
    if (diff == 1) return 'Yesterday';
    return '$diff days ago';
  }

  void _showAnnouncementDetail(BuildContext context, Announcement a) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppTheme.radiusXl)),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(24, 16, 24, MediaQuery.of(ctx).viewInsets.bottom + 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40, height: 4,
                decoration: BoxDecoration(color: AppTheme.dividerColor, borderRadius: BorderRadius.circular(2)),
              ),
            ),
            const SizedBox(height: 24),
            if (a.isImportant)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: AppTheme.errorColor.withAlpha(18),
                  borderRadius: BorderRadius.circular(AppTheme.radiusRound),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.priority_high_rounded, size: 14, color: AppTheme.errorColor),
                    SizedBox(width: 4),
                    Text('Important', style: TextStyle(color: AppTheme.errorColor, fontWeight: FontWeight.w600, fontSize: 12)),
                  ],
                ),
              ),
            Text(a.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.person_outline, size: 16, color: AppTheme.textSecondary),
                const SizedBox(width: 6),
                Text(a.author, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13)),
                const SizedBox(width: 16),
                const Icon(Icons.schedule_rounded, size: 16, color: AppTheme.textSecondary),
                const SizedBox(width: 6),
                Text('${a.date.day}/${a.date.month}/${a.date.year}', style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13)),
              ],
            ),
            const SizedBox(height: 20),
            const Divider(),
            const SizedBox(height: 16),
            Text(a.body, style: const TextStyle(fontSize: 15, height: 1.6, color: AppTheme.textPrimary)),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

// ─── Reusable Widgets ───

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;

  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
          decoration: BoxDecoration(
            color: AppTheme.surfaceColor,
            borderRadius: BorderRadius.circular(AppTheme.radiusMd),
            boxShadow: AppTheme.softShadow,
          ),
          child: Column(
            children: [
              Icon(icon, color: color, size: 24),
              const SizedBox(height: 8),
              Text(
                value,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ClassCard extends StatelessWidget {
  final TimetableEntry entry;
  final int index;

  const _ClassCard({required this.entry, required this.index});

  @override
  Widget build(BuildContext context) {
    final color = AppTheme.subjectColor(index);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        boxShadow: AppTheme.softShadow,
      ),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 44,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.subjectName,
                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                ),
                const SizedBox(height: 4),
                Text(
                  '${entry.teacherName}  •  ${entry.room}',
                  style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: color.withAlpha(18),
              borderRadius: BorderRadius.circular(AppTheme.radiusRound),
            ),
            child: Text(
              '${entry.startTime} - ${entry.endTime}',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? trailing;

  const _SectionHeader({required this.title, this.subtitle, this.trailing});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimary,
                ),
              ),
              if (subtitle != null)
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Text(
                    subtitle!,
                    style: const TextStyle(fontSize: 13, color: AppTheme.textSecondary),
                  ),
                ),
            ],
          ),
        ),
        if (trailing != null) trailing!,
      ],
    );
  }
}
