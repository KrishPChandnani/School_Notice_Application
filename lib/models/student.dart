class Student {
  final String id;
  final String name;
  final String email;
  final String grade;
  final String section;
  final String rollNumber;
  final String avatarUrl;

  const Student({
    required this.id,
    required this.name,
    required this.email,
    required this.grade,
    required this.section,
    required this.rollNumber,
    this.avatarUrl = '',
  });
}
