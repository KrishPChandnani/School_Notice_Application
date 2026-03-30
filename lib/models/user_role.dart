enum UserRole { student, teacher, parent }

class AppSession {
  AppSession._();
  static UserRole currentRole = UserRole.student;
}
