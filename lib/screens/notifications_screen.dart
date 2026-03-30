import 'package:flutter/material.dart';
import '../models/user_role.dart';
import '../utils/app_theme.dart';
import '../data/sample_data.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = _buildNotifications();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          TextButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('All notifications marked as read')),
              );
            },
            child: const Text('Mark all read', style: TextStyle(color: Colors.white70, fontSize: 13)),
          ),
        ],
      ),
      body: items.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.notifications_off_outlined, size: 64, color: AppTheme.textSecondary.withAlpha(100)),
                  const SizedBox(height: 16),
                  const Text('No notifications', style: TextStyle(fontSize: 16, color: AppTheme.textSecondary)),
                ],
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: items.length,
              separatorBuilder: (_, __) => const Divider(height: 1, indent: 72),
              itemBuilder: (context, index) {
                final n = items[index];
                return _NotificationTile(notification: n);
              },
            ),
    );
  }

  List<_NotificationItem> _buildNotifications() {
    final list = <_NotificationItem>[];

    // From announcements
    for (final a in SampleData.announcements) {
      list.add(_NotificationItem(
        icon: a.isImportant ? Icons.warning_amber_rounded : Icons.campaign_outlined,
        color: a.isImportant ? AppTheme.errorColor : AppTheme.primaryColor,
        title: a.title,
        subtitle: a.body,
        time: _timeAgo(a.date),
        isUnread: DateTime.now().difference(a.date).inDays < 2,
      ));
    }

    // Role-aware system notifications
    if (AppSession.currentRole == UserRole.teacher) {
      list.insert(0, _NotificationItem(
        icon: Icons.fact_check_rounded,
        color: AppTheme.successColor,
        title: 'Attendance Submitted',
        subtitle: 'Attendance for Class 10-A has been saved for today.',
        time: '1h ago',
        isUnread: true,
      ));
      list.insert(1, _NotificationItem(
        icon: Icons.people_rounded,
        color: AppTheme.warningColor,
        title: '3 Students Below 75%',
        subtitle: 'Some students in your class have low attendance.',
        time: '4h ago',
        isUnread: true,
      ));
    } else {
      list.insert(0, _NotificationItem(
        icon: Icons.assignment_turned_in_outlined,
        color: AppTheme.successColor,
        title: 'Attendance Updated',
        subtitle: 'Your attendance for March 28 has been recorded.',
        time: '2h ago',
        isUnread: true,
      ));
      list.insert(1, _NotificationItem(
        icon: Icons.grade_outlined,
        color: AppTheme.accentColor,
        title: 'Mid-Term Results Published',
        subtitle: 'Check your grades for the Mid-Term examination.',
        time: '5h ago',
        isUnread: true,
      ));
    }

    return list;
  }

  String _timeAgo(DateTime date) {
    final diff = DateTime.now().difference(date);
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return '${date.day}/${date.month}';
  }
}

class _NotificationItem {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final String time;
  final bool isUnread;

  const _NotificationItem({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.time,
    this.isUnread = false,
  });
}

class _NotificationTile extends StatelessWidget {
  final _NotificationItem notification;

  const _NotificationTile({required this.notification});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: notification.isUnread ? AppTheme.primaryColor.withAlpha(6) : null,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        leading: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: notification.color.withAlpha(20),
            borderRadius: BorderRadius.circular(AppTheme.radiusMd),
          ),
          child: Icon(notification.icon, color: notification.color, size: 22),
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(
                notification.title,
                style: TextStyle(
                  fontWeight: notification.isUnread ? FontWeight.w700 : FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ),
            Text(notification.time, style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            notification.subtitle,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 13, color: AppTheme.textSecondary, height: 1.3),
          ),
        ),
        trailing: notification.isUnread
            ? Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(color: AppTheme.primaryColor, shape: BoxShape.circle),
              )
            : null,
      ),
    );
  }
}
