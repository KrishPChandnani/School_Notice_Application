import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../models/timetable_entry.dart';
import '../utils/app_theme.dart';
import 'notifications_screen.dart';
import 'announcements_screen.dart';
import 'mark_attendance_screen.dart';

class TeacherHomePage extends StatelessWidget {
  const TeacherHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final teacher = SampleData.teacher;
    final todaySchedule = _todaySchedule();
    final classSize = SampleData.classStudents.length;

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
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
        children: [
          // ─── Welcome Card ───
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF0D47A1), Color(0xFF1565C0)],
              ),
              borderRadius: BorderRadius.circular(AppTheme.radiusLg),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primaryDark.withAlpha(40),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: Colors.white.withAlpha(40),
                  child: const Icon(Icons.school_rounded, color: Colors.white, size: 26),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hello, ${teacher.name}! 👋',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${teacher.subject} Teacher  •  ${teacher.employeeId}',
                        style: TextStyle(fontSize: 13, color: Colors.white.withAlpha(200)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // ─── Quick Stats ───
          Row(
            children: [
              _TeacherStat(
                label: 'Students',
                value: '$classSize',
                icon: Icons.people_rounded,
                color: AppTheme.primaryColor,
              ),
              const SizedBox(width: 12),
              _TeacherStat(
                label: 'Class Avg',
                value: '${_classAverage()}%',
                icon: Icons.trending_up_rounded,
                color: AppTheme.successColor,
              ),
              const SizedBox(width: 12),
              _TeacherStat(
                label: 'Classes',
                value: '${teacher.classesHandled.length}',
                icon: Icons.class_rounded,
                color: AppTheme.accentColor,
              ),
            ],
          ),

          const SizedBox(height: 28),

          // ─── Quick Actions ───
          const Text(
            'Quick Actions',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.textPrimary),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _ActionCard(
                  icon: Icons.fact_check_rounded,
                  label: 'Mark\nAttendance',
                  color: AppTheme.successColor,
                  onTap: () => Navigator.push(
                    context,
                    AppTheme.slideRoute(const MarkAttendanceScreen()),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _ActionCard(
                  icon: Icons.campaign_rounded,
                  label: 'New\nAnnouncement',
                  color: AppTheme.primaryColor,
                  onTap: () => Navigator.push(
                    context,
                    AppTheme.slideRoute(const AnnouncementsScreen(canCreate: true)),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _ActionCard(
                  icon: Icons.assignment_rounded,
                  label: 'Enter\nGrades',
                  color: AppTheme.accentColor,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Grade entry coming soon')),
                    );
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 28),

          // ─── Today's Schedule ───
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Today's Schedule",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.textPrimary),
                    ),
                    Text(
                      TimetableEntry.dayName(DateTime.now().weekday),
                      style: const TextStyle(fontSize: 13, color: AppTheme.textSecondary),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          if (todaySchedule.isEmpty)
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
                  Text('No classes today!', style: TextStyle(color: AppTheme.textSecondary)),
                ],
              ),
            )
          else
            ...todaySchedule.asMap().entries.map((entry) {
              final i = entry.key;
              final c = entry.value;
              return Padding(
                padding: EdgeInsets.only(bottom: i < todaySchedule.length - 1 ? 10 : 0),
                child: _ScheduleCard(entry: c),
              );
            }),

          const SizedBox(height: 28),

          // ─── Recent Announcements ───
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Recent Announcements',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.textPrimary),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.push(
                  context,
                  AppTheme.slideRoute(const AnnouncementsScreen(canCreate: true)),
                ),
                child: const Text('Manage', style: TextStyle(fontSize: 13)),
              ),
            ],
          ),
          const SizedBox(height: 12),

          ...SampleData.announcements.take(3).map(
            (a) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.surfaceColor,
                  borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                  boxShadow: AppTheme.softShadow,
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
                        a.isImportant ? Icons.priority_high_rounded : Icons.campaign_outlined,
                        color: a.isImportant ? AppTheme.errorColor : AppTheme.primaryColor,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(a.title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                          const SizedBox(height: 2),
                          Text(
                            '${a.author}  •  ${_daysAgo(a.date)}',
                            style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right_rounded, color: AppTheme.textSecondary, size: 20),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<TimetableEntry> _todaySchedule() {
    final today = DateTime.now().weekday;
    // Teacher sees only their own subject's classes
    return SampleData.timetable
        .where((e) => e.dayOfWeek == today && e.teacherName == SampleData.teacher.name)
        .toList();
  }

  String _classAverage() {
    final grades = SampleData.gradeRecords;
    if (grades.isEmpty) return '0.0';
    final avg = grades.map((g) => g.percentage).reduce((a, b) => a + b) / grades.length;
    return avg.toStringAsFixed(1);
  }

  String _daysAgo(DateTime d) {
    final diff = DateTime.now().difference(d).inDays;
    if (diff == 0) return 'Today';
    if (diff == 1) return 'Yesterday';
    return '$diff days ago';
  }
}

// ─── Widgets ───

class _TeacherStat extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _TeacherStat({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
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
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color),
            ),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
          ],
        ),
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ActionCard({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
        decoration: BoxDecoration(
          color: color.withAlpha(12),
          borderRadius: BorderRadius.circular(AppTheme.radiusMd),
          border: Border.all(color: color.withAlpha(30)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 10),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: color,
                height: 1.3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ScheduleCard extends StatelessWidget {
  final TimetableEntry entry;

  const _ScheduleCard({required this.entry});

  @override
  Widget build(BuildContext context) {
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
              color: AppTheme.primaryColor,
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
                  '${entry.room}  •  Class ${SampleData.teacher.classesHandled.first}',
                  style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withAlpha(18),
              borderRadius: BorderRadius.circular(AppTheme.radiusRound),
            ),
            child: Text(
              '${entry.startTime} - ${entry.endTime}',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppTheme.primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
