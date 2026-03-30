import 'package:flutter/material.dart';
import '../models/user_role.dart';
import '../utils/app_theme.dart';
import 'student_home_page.dart';
import 'teacher_home_page.dart';
import 'timetable_screen.dart';
import 'grades_screen.dart';
import 'attendance_screen.dart';
import 'students_screen.dart';
import 'profile_screen.dart';

class DashboardScreen extends StatefulWidget {
  final UserRole role;
  const DashboardScreen({super.key, required this.role});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;

  late final List<Widget> _pages;
  late final List<NavigationDestination> _destinations;

  bool get _isTeacher => widget.role == UserRole.teacher;
  bool get _isParent => widget.role == UserRole.parent;

  @override
  void initState() {
    super.initState();

    if (_isTeacher) {
      _pages = const [
        TeacherHomePage(),
        StudentsScreen(),
        TimetableScreen(isTeacher: true),
        ProfileScreen(isTeacher: true),
      ];
      _destinations = const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home_rounded),
          label: 'Home',
        ),
        NavigationDestination(
          icon: Icon(Icons.people_outlined),
          selectedIcon: Icon(Icons.people_rounded),
          label: 'Students',
        ),
        NavigationDestination(
          icon: Icon(Icons.calendar_month_outlined),
          selectedIcon: Icon(Icons.calendar_month_rounded),
          label: 'Schedule',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outlined),
          selectedIcon: Icon(Icons.person_rounded),
          label: 'Profile',
        ),
      ];
    } else if (_isParent) {
      // Parent sees child's info in read-only mode
      _pages = const [
        StudentHomePage(),
        GradesScreen(),
        AttendanceScreen(),
        ProfileScreen(isTeacher: false),
      ];
      _destinations = const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home_rounded),
          label: 'Home',
        ),
        NavigationDestination(
          icon: Icon(Icons.assessment_outlined),
          selectedIcon: Icon(Icons.assessment_rounded),
          label: 'Grades',
        ),
        NavigationDestination(
          icon: Icon(Icons.fact_check_outlined),
          selectedIcon: Icon(Icons.fact_check_rounded),
          label: 'Attendance',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outlined),
          selectedIcon: Icon(Icons.person_rounded),
          label: 'Profile',
        ),
      ];
    } else {
      _pages = const [
        StudentHomePage(),
        TimetableScreen(isTeacher: false),
        GradesScreen(),
        ProfileScreen(isTeacher: false),
      ];
      _destinations = const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home_rounded),
          label: 'Home',
        ),
        NavigationDestination(
          icon: Icon(Icons.calendar_month_outlined),
          selectedIcon: Icon(Icons.calendar_month_rounded),
          label: 'Timetable',
        ),
        NavigationDestination(
          icon: Icon(Icons.assessment_outlined),
          selectedIcon: Icon(Icons.assessment_rounded),
          label: 'Grades',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outlined),
          selectedIcon: Icon(Icons.person_rounded),
          label: 'Profile',
        ),
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppTheme.surfaceColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(8),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: NavigationBar(
          selectedIndex: _currentIndex,
          onDestinationSelected: (i) => setState(() => _currentIndex = i),
          destinations: _destinations,
        ),
      ),
    );
  }
}
