import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../models/attendance_record.dart';
import '../utils/app_theme.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  final bool isTeacher;
  const ProfileScreen({super.key, required this.isTeacher});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        automaticallyImplyLeading: false,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
        children: [
          // ─── Profile Card ───
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppTheme.surfaceColor,
              borderRadius: BorderRadius.circular(AppTheme.radiusLg),
              boxShadow: AppTheme.cardShadow,
            ),
            child: isTeacher ? _buildTeacherProfile() : _buildStudentProfile(),
          ),

          const SizedBox(height: 24),

          // ─── Info Section ───
          const Text(
            'Information',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.textPrimary),
          ),
          const SizedBox(height: 12),

          if (isTeacher) ..._teacherInfoTiles() else ..._studentInfoTiles(),

          const SizedBox(height: 24),

          // ─── Settings Section ───
          const Text(
            'Settings',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.textPrimary),
          ),
          const SizedBox(height: 12),

          _SettingsTile(
            icon: Icons.notifications_outlined,
            title: 'Notifications',
            subtitle: 'Push notification preferences',
            trailing: Switch(
              value: true,
              onChanged: (_) {},
              activeColor: AppTheme.primaryColor,
            ),
          ),
          const SizedBox(height: 8),
          _SettingsTile(
            icon: Icons.dark_mode_outlined,
            title: 'Dark Mode',
            subtitle: 'Coming soon',
            trailing: Switch(
              value: false,
              onChanged: null,
              activeColor: AppTheme.primaryColor,
            ),
          ),
          const SizedBox(height: 8),
          _SettingsTile(
            icon: Icons.language_rounded,
            title: 'Language',
            subtitle: 'English',
            trailing: const Icon(Icons.chevron_right_rounded, color: AppTheme.textSecondary),
          ),
          const SizedBox(height: 8),
          _SettingsTile(
            icon: Icons.info_outline,
            title: 'About',
            subtitle: 'Version 1.0.0',
            trailing: const Icon(Icons.chevron_right_rounded, color: AppTheme.textSecondary),
          ),

          const SizedBox(height: 32),

          // ─── Sign Out ───
          SizedBox(
            height: 50,
            child: OutlinedButton.icon(
              onPressed: () => _confirmSignOut(context),
              icon: const Icon(Icons.logout_rounded, color: AppTheme.errorColor),
              label: const Text('Sign Out', style: TextStyle(color: AppTheme.errorColor)),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: AppTheme.errorColor.withAlpha(60)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStudentProfile() {
    final s = SampleData.student;
    return Row(
      children: [
        CircleAvatar(
          radius: 32,
          backgroundColor: AppTheme.primaryColor.withAlpha(18),
          child: Text(
            s.name.split(' ').map((w) => w[0]).take(2).join(),
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AppTheme.primaryColor,
              fontSize: 20,
            ),
          ),
        ),
        const SizedBox(width: 18),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                s.name,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                s.email,
                style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13),
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withAlpha(15),
                  borderRadius: BorderRadius.circular(AppTheme.radiusRound),
                ),
                child: const Text(
                  'Student',
                  style: TextStyle(
                    color: AppTheme.primaryColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTeacherProfile() {
    final t = SampleData.teacher;
    return Row(
      children: [
        CircleAvatar(
          radius: 32,
          backgroundColor: AppTheme.primaryDark.withAlpha(18),
          child: const Icon(Icons.school_rounded, color: AppTheme.primaryDark, size: 28),
        ),
        const SizedBox(width: 18),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                t.name,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                t.email,
                style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13),
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.primaryDark.withAlpha(15),
                  borderRadius: BorderRadius.circular(AppTheme.radiusRound),
                ),
                child: const Text(
                  'Teacher / Admin',
                  style: TextStyle(
                    color: AppTheme.primaryDark,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  List<Widget> _studentInfoTiles() {
    final s = SampleData.student;
    final records = SampleData.attendanceRecords;
    final present = records
        .where((r) => r.status == AttendanceStatus.present || r.status == AttendanceStatus.late)
        .length;
    final pct = records.isEmpty ? 0.0 : (present / records.length) * 100;

    return [
      _InfoTile(icon: Icons.class_rounded, label: 'Class', value: '${s.grade}-${s.section}'),
      const SizedBox(height: 8),
      _InfoTile(icon: Icons.badge_outlined, label: 'Roll Number', value: '#${s.rollNumber}'),
      const SizedBox(height: 8),
      _InfoTile(
        icon: Icons.check_circle_outline,
        label: 'Attendance',
        value: '${pct.toStringAsFixed(1)}%',
        valueColor: pct >= 75 ? AppTheme.successColor : AppTheme.errorColor,
      ),
      const SizedBox(height: 8),
      _InfoTile(icon: Icons.email_outlined, label: 'Email', value: s.email),
    ];
  }

  List<Widget> _teacherInfoTiles() {
    final t = SampleData.teacher;
    return [
      _InfoTile(icon: Icons.book_outlined, label: 'Subject', value: '${t.subject} (${t.subjectCode})'),
      const SizedBox(height: 8),
      _InfoTile(icon: Icons.badge_outlined, label: 'Employee ID', value: t.employeeId),
      const SizedBox(height: 8),
      _InfoTile(icon: Icons.class_rounded, label: 'Classes', value: t.classesHandled.join(', ')),
      const SizedBox(height: 8),
      _InfoTile(
        icon: Icons.people_rounded,
        label: 'Total Students',
        value: '${SampleData.classStudents.length}',
      ),
      const SizedBox(height: 8),
      _InfoTile(icon: Icons.email_outlined, label: 'Email', value: t.email),
    ];
  }

  void _confirmSignOut(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTheme.radiusLg)),
        title: const Text('Sign Out'),
        content: const Text('Are you sure you want to sign out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pushAndRemoveUntil(
                context,
                AppTheme.slideRoute(const LoginScreen()),
                (route) => false,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.errorColor,
            ),
            child: const Text('Sign Out'),
          ),
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color? valueColor;

  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
    this.valueColor,
  });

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
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withAlpha(12),
              borderRadius: BorderRadius.circular(AppTheme.radiusSm),
            ),
            child: Icon(icon, color: AppTheme.primaryColor, size: 18),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(label, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13)),
          ),
          Flexible(
            child: Text(
              value,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: valueColor ?? AppTheme.textPrimary,
              ),
              textAlign: TextAlign.end,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Widget trailing;

  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        boxShadow: AppTheme.softShadow,
      ),
      child: Row(
        children: [
          Icon(icon, color: AppTheme.textSecondary, size: 22),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
                Text(subtitle, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
              ],
            ),
          ),
          trailing,
        ],
      ),
    );
  }
}
