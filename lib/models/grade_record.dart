class GradeRecord {
  final String id;
  final String subjectName;
  final String examName;
  final double marksObtained;
  final double totalMarks;
  final String grade;

  const GradeRecord({
    required this.id,
    required this.subjectName,
    required this.examName,
    required this.marksObtained,
    required this.totalMarks,
    required this.grade,
  });

  double get percentage => (marksObtained / totalMarks) * 100;
}
