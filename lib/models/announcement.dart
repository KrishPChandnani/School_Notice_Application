class Announcement {
  final String id;
  final String title;
  final String body;
  final String author;
  final DateTime date;
  final bool isImportant;

  const Announcement({
    required this.id,
    required this.title,
    required this.body,
    required this.author,
    required this.date,
    this.isImportant = false,
  });
}
