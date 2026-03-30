class Teacher {
  final String id;
  final String name;
  final String email;
  final String subject;
  final String subjectCode;
  final String employeeId;
  final List<String> classesHandled;

  const Teacher({
    required this.id,
    required this.name,
    required this.email,
    required this.subject,
    required this.subjectCode,
    required this.employeeId,
    required this.classesHandled,
  });
}
