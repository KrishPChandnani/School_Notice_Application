class TimetableEntry {
  final String id;
  final String subjectName;
  final String teacherName;
  final String room;
  final String startTime;
  final String endTime;
  final int dayOfWeek; // 1=Monday, 7=Sunday

  const TimetableEntry({
    required this.id,
    required this.subjectName,
    required this.teacherName,
    required this.room,
    required this.startTime,
    required this.endTime,
    required this.dayOfWeek,
  });

  static String dayName(int day) {
    const days = [
      '',
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    return days[day];
  }
}
