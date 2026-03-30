import 'dart:async';
import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../models/timetable_entry.dart';
import '../utils/app_theme.dart';

class TimetableScreen extends StatefulWidget {
  final bool isTeacher;
  const TimetableScreen({super.key, required this.isTeacher});

  @override
  State<TimetableScreen> createState() => _TimetableScreenState();
}

class _TimetableScreenState extends State<TimetableScreen> with TickerProviderStateMixin {
  late final TabController _tabController;
  late final Timer _refreshTimer;
  final _days = [1, 2, 3, 4, 5];

  @override
  void initState() {
    super.initState();
    // Start on today's tab (Mon-Fri), default to Monday if weekend
    final today = DateTime.now().weekday;
    final initialIndex = (today >= 1 && today <= 5) ? today - 1 : 0;
    _tabController = TabController(length: 5, vsync: this, initialIndex: initialIndex);
    // Refresh current-class indicator every minute
    _refreshTimer = Timer.periodic(const Duration(minutes: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _refreshTimer.cancel();
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isTeacher ? 'My Teaching Schedule' : 'My Timetable'),
        automaticallyImplyLeading: false,
        bottom: TabBar(
          controller: _tabController,
          isScrollable: false,
          indicatorColor: Colors.white,
          indicatorWeight: 3,
          labelStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
          unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w400, fontSize: 13),
          tabs: _days.map((d) {
            final name = TimetableEntry.dayName(d);
            final isToday = DateTime.now().weekday == d;
            return Tab(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(name.substring(0, 3)),
                  if (isToday)
                    Container(
                      margin: const EdgeInsets.only(left: 4),
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: AppTheme.accentColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: _days.map((day) => _buildDayView(day)).toList(),
      ),
    );
  }

  Widget _buildDayView(int day) {
    var entries = SampleData.timetable.where((e) => e.dayOfWeek == day).toList();

    // Teacher only sees their own classes
    if (widget.isTeacher) {
      entries = entries.where((e) => e.teacherName == SampleData.teacher.name).toList();
    }

    if (entries.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.free_breakfast_rounded, size: 56, color: AppTheme.textSecondary.withAlpha(100)),
            const SizedBox(height: 16),
            Text(
              widget.isTeacher ? 'No classes to teach' : 'No classes',
              style: const TextStyle(fontSize: 16, color: AppTheme.textSecondary),
            ),
          ],
        ),
      );
    }

    final now = TimeOfDay.now();
    final isToday = DateTime.now().weekday == day;

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
      itemCount: entries.length,
      itemBuilder: (context, index) {
        final entry = entries[index];
        final color = AppTheme.subjectColor(
          SampleData.subjects.indexWhere((s) => s.name == entry.subjectName).clamp(0, 7),
        );

        // Determine if this is the current class
        bool isCurrent = false;
        if (isToday) {
          final startParts = entry.startTime.split(':');
          final endParts = entry.endTime.split(':');
          final startMin = int.parse(startParts[0]) * 60 + int.parse(startParts[1]);
          final endMin = int.parse(endParts[0]) * 60 + int.parse(endParts[1]);
          final nowMin = now.hour * 60 + now.minute;
          isCurrent = nowMin >= startMin && nowMin <= endMin;
        }

        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _TimetableCard(
            entry: entry,
            color: color,
            isCurrent: isCurrent,
            isTeacher: widget.isTeacher,
            number: index + 1,
          ),
        );
      },
    );
  }
}

class _TimetableCard extends StatelessWidget {
  final TimetableEntry entry;
  final Color color;
  final bool isCurrent;
  final bool isTeacher;
  final int number;

  const _TimetableCard({
    required this.entry,
    required this.color,
    required this.isCurrent,
    required this.isTeacher,
    required this.number,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isCurrent ? color.withAlpha(10) : AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        boxShadow: AppTheme.softShadow,
        border: isCurrent ? Border.all(color: color.withAlpha(60), width: 1.5) : null,
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            // Color bar
            Container(
              width: 5,
              decoration: BoxDecoration(
                color: color,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  bottomLeft: Radius.circular(12),
                ),
              ),
            ),
            // Content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    // Period number
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: color.withAlpha(18),
                        borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                      ),
                      child: Center(
                        child: Text(
                          '$number',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: color,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  entry.subjectName,
                                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                                ),
                              ),
                              if (isCurrent)
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: color,
                                    borderRadius: BorderRadius.circular(AppTheme.radiusRound),
                                  ),
                                  child: const Text(
                                    'NOW',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Icon(
                                isTeacher ? Icons.meeting_room_outlined : Icons.person_outline,
                                size: 14,
                                color: AppTheme.textSecondary,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                isTeacher ? entry.room : entry.teacherName,
                                style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary),
                              ),
                              const SizedBox(width: 14),
                              const Icon(Icons.schedule_rounded, size: 14, color: AppTheme.textSecondary),
                              const SizedBox(width: 4),
                              Text(
                                '${entry.startTime} - ${entry.endTime}',
                                style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary),
                              ),
                            ],
                          ),
                          if (isTeacher) ...[
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(Icons.location_on_outlined, size: 14, color: AppTheme.textSecondary),
                                const SizedBox(width: 4),
                                Text(
                                  'Class ${SampleData.teacher.classesHandled.first}',
                                  style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
