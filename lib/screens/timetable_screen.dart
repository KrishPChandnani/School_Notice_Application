import 'package:flutter/material.dart';
import '../utils/app_theme.dart';
import '../data/sample_data.dart';

class TimetableScreen extends StatefulWidget {
  const TimetableScreen({super.key});

  @override
  State<TimetableScreen> createState() => _TimetableScreenState();
}

class _TimetableScreenState extends State<TimetableScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    // 5 days: Mon-Fri
    _tabController = TabController(length: 5, vsync: this);
    // Start on today's tab if weekday
    final today = DateTime.now().weekday;
    if (today >= 1 && today <= 5) {
      _tabController.index = today - 1;
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          AppBar(
            title: const Text('Timetable'),
            automaticallyImplyLeading: false,
            backgroundColor: AppTheme.primaryColor,
            foregroundColor: Colors.white,
            bottom: TabBar(
              controller: _tabController,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white60,
              indicatorColor: Colors.white,
              tabs: const [
                Tab(text: 'Mon'),
                Tab(text: 'Tue'),
                Tab(text: 'Wed'),
                Tab(text: 'Thu'),
                Tab(text: 'Fri'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: List.generate(5, (dayIndex) {
                final dayClasses = SampleData.timetable
                    .where((e) => e.dayOfWeek == dayIndex + 1)
                    .toList();

                if (dayClasses.isEmpty) {
                  return const Center(child: Text('No classes'));
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: dayClasses.length,
                  itemBuilder: (context, index) {
                    final entry = dayClasses[index];
                    final colors = [
                      AppTheme.primaryColor,
                      AppTheme.secondaryColor,
                      AppTheme.accentColor,
                      AppTheme.errorColor,
                      const Color(0xFF7E57C2),
                    ];
                    final color = colors[index % colors.length];

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Card(
                        child: IntrinsicHeight(
                          child: Row(
                            children: [
                              Container(
                                width: 5,
                                decoration: BoxDecoration(
                                  color: color,
                                  borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(16),
                                    bottomLeft: Radius.circular(16),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.all(14),
                                  child: Row(
                                    children: [
                                      // Time column
                                      SizedBox(
                                        width: 58,
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Text(entry.startTime, style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: color)),
                                            const Text('to', style: TextStyle(fontSize: 10, color: AppTheme.textSecondary)),
                                            Text(entry.endTime, style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: color)),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Container(width: 1, height: 45, color: Colors.grey.shade300),
                                      const SizedBox(width: 14),
                                      // Details
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(entry.subjectName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                                            const SizedBox(height: 4),
                                            Row(
                                              children: [
                                                Icon(Icons.person_outline, size: 14, color: AppTheme.textSecondary),
                                                const SizedBox(width: 4),
                                                Text(entry.teacherName, style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                                              ],
                                            ),
                                            const SizedBox(height: 2),
                                            Row(
                                              children: [
                                                Icon(Icons.room_outlined, size: 14, color: AppTheme.textSecondary),
                                                const SizedBox(width: 4),
                                                Text(entry.room, style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                                              ],
                                            ),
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
                      ),
                    );
                  },
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
