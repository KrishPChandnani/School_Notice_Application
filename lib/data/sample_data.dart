import '../models/student.dart';
import '../models/teacher.dart';
import '../models/subject.dart';
import '../models/attendance_record.dart';
import '../models/grade_record.dart';
import '../models/timetable_entry.dart';
import '../models/announcement.dart';

class SampleData {
  // ─── Current Student (logged-in student) ───
  static const student = Student(
    id: '1',
    name: 'John Doe',
    email: 'john.doe@school.edu',
    grade: '10',
    section: 'A',
    rollNumber: '24',
  );

  // ─── Current Teacher (logged-in teacher) ───
  static const teacher = Teacher(
    id: 't1',
    name: 'Mrs. Sharma',
    email: 'sharma@school.edu',
    subject: 'Mathematics',
    subjectCode: 'MATH101',
    employeeId: 'EMP042',
    classesHandled: ['10-A', '10-B'],
  );

  // ─── Students in Class 10-A (for teacher view) ───
  static const classStudents = <Student>[
    Student(id: '1', name: 'John Doe', email: 'john.doe@school.edu', grade: '10', section: 'A', rollNumber: '1'),
    Student(id: '2', name: 'Priya Sharma', email: 'priya.s@school.edu', grade: '10', section: 'A', rollNumber: '2'),
    Student(id: '3', name: 'Rahul Patel', email: 'rahul.p@school.edu', grade: '10', section: 'A', rollNumber: '3'),
    Student(id: '4', name: 'Ananya Gupta', email: 'ananya.g@school.edu', grade: '10', section: 'A', rollNumber: '4'),
    Student(id: '5', name: 'Arjun Singh', email: 'arjun.s@school.edu', grade: '10', section: 'A', rollNumber: '5'),
    Student(id: '6', name: 'Meera Reddy', email: 'meera.r@school.edu', grade: '10', section: 'A', rollNumber: '6'),
    Student(id: '7', name: 'Karan Verma', email: 'karan.v@school.edu', grade: '10', section: 'A', rollNumber: '7'),
    Student(id: '8', name: 'Sneha Iyer', email: 'sneha.i@school.edu', grade: '10', section: 'A', rollNumber: '8'),
    Student(id: '9', name: 'Vikram Malhotra', email: 'vikram.m@school.edu', grade: '10', section: 'A', rollNumber: '9'),
    Student(id: '10', name: 'Riya Chopra', email: 'riya.c@school.edu', grade: '10', section: 'A', rollNumber: '10'),
  ];

  static const subjects = [
    Subject(id: '1', name: 'Mathematics', teacherName: 'Mrs. Sharma', code: 'MATH101'),
    Subject(id: '2', name: 'Physics', teacherName: 'Mr. Verma', code: 'PHY101'),
    Subject(id: '3', name: 'Chemistry', teacherName: 'Dr. Gupta', code: 'CHEM101'),
    Subject(id: '4', name: 'English', teacherName: 'Ms. Patel', code: 'ENG101'),
    Subject(id: '5', name: 'Computer Science', teacherName: 'Mr. Iyer', code: 'CS101'),
    Subject(id: '6', name: 'History', teacherName: 'Mrs. Reddy', code: 'HIST101'),
  ];

  static final attendanceRecords = [
    AttendanceRecord(id: '1', subjectName: 'Mathematics', date: DateTime(2026, 3, 28), status: AttendanceStatus.present),
    AttendanceRecord(id: '2', subjectName: 'Physics', date: DateTime(2026, 3, 28), status: AttendanceStatus.present),
    AttendanceRecord(id: '3', subjectName: 'Chemistry', date: DateTime(2026, 3, 28), status: AttendanceStatus.late),
    AttendanceRecord(id: '4', subjectName: 'English', date: DateTime(2026, 3, 27), status: AttendanceStatus.present),
    AttendanceRecord(id: '5', subjectName: 'Computer Science', date: DateTime(2026, 3, 27), status: AttendanceStatus.present),
    AttendanceRecord(id: '6', subjectName: 'History', date: DateTime(2026, 3, 27), status: AttendanceStatus.absent),
    AttendanceRecord(id: '7', subjectName: 'Mathematics', date: DateTime(2026, 3, 26), status: AttendanceStatus.present),
    AttendanceRecord(id: '8', subjectName: 'Physics', date: DateTime(2026, 3, 26), status: AttendanceStatus.present),
    AttendanceRecord(id: '9', subjectName: 'Chemistry', date: DateTime(2026, 3, 26), status: AttendanceStatus.present),
    AttendanceRecord(id: '10', subjectName: 'English', date: DateTime(2026, 3, 25), status: AttendanceStatus.excused),
    AttendanceRecord(id: '11', subjectName: 'Computer Science', date: DateTime(2026, 3, 25), status: AttendanceStatus.present),
    AttendanceRecord(id: '12', subjectName: 'History', date: DateTime(2026, 3, 25), status: AttendanceStatus.present),
  ];

  static const gradeRecords = [
    GradeRecord(id: '1', subjectName: 'Mathematics', examName: 'Mid-Term', marksObtained: 87, totalMarks: 100, grade: 'A'),
    GradeRecord(id: '2', subjectName: 'Physics', examName: 'Mid-Term', marksObtained: 78, totalMarks: 100, grade: 'B+'),
    GradeRecord(id: '3', subjectName: 'Chemistry', examName: 'Mid-Term', marksObtained: 92, totalMarks: 100, grade: 'A+'),
    GradeRecord(id: '4', subjectName: 'English', examName: 'Mid-Term', marksObtained: 85, totalMarks: 100, grade: 'A'),
    GradeRecord(id: '5', subjectName: 'Computer Science', examName: 'Mid-Term', marksObtained: 95, totalMarks: 100, grade: 'A+'),
    GradeRecord(id: '6', subjectName: 'History', examName: 'Mid-Term', marksObtained: 72, totalMarks: 100, grade: 'B'),
    GradeRecord(id: '7', subjectName: 'Mathematics', examName: 'Unit Test 1', marksObtained: 22, totalMarks: 25, grade: 'A'),
    GradeRecord(id: '8', subjectName: 'Physics', examName: 'Unit Test 1', marksObtained: 19, totalMarks: 25, grade: 'B+'),
    GradeRecord(id: '9', subjectName: 'Chemistry', examName: 'Unit Test 1', marksObtained: 24, totalMarks: 25, grade: 'A+'),
  ];

  static const timetable = [
    // Monday
    TimetableEntry(id: '1', subjectName: 'Mathematics', teacherName: 'Mrs. Sharma', room: 'Room 101', startTime: '08:00', endTime: '08:45', dayOfWeek: 1),
    TimetableEntry(id: '2', subjectName: 'Physics', teacherName: 'Mr. Verma', room: 'Lab 1', startTime: '08:50', endTime: '09:35', dayOfWeek: 1),
    TimetableEntry(id: '3', subjectName: 'English', teacherName: 'Ms. Patel', room: 'Room 103', startTime: '09:50', endTime: '10:35', dayOfWeek: 1),
    TimetableEntry(id: '4', subjectName: 'Chemistry', teacherName: 'Dr. Gupta', room: 'Lab 2', startTime: '10:40', endTime: '11:25', dayOfWeek: 1),
    TimetableEntry(id: '5', subjectName: 'Computer Science', teacherName: 'Mr. Iyer', room: 'Computer Lab', startTime: '11:40', endTime: '12:25', dayOfWeek: 1),
    // Tuesday
    TimetableEntry(id: '6', subjectName: 'History', teacherName: 'Mrs. Reddy', room: 'Room 105', startTime: '08:00', endTime: '08:45', dayOfWeek: 2),
    TimetableEntry(id: '7', subjectName: 'Mathematics', teacherName: 'Mrs. Sharma', room: 'Room 101', startTime: '08:50', endTime: '09:35', dayOfWeek: 2),
    TimetableEntry(id: '8', subjectName: 'Chemistry', teacherName: 'Dr. Gupta', room: 'Lab 2', startTime: '09:50', endTime: '10:35', dayOfWeek: 2),
    TimetableEntry(id: '9', subjectName: 'Physics', teacherName: 'Mr. Verma', room: 'Lab 1', startTime: '10:40', endTime: '11:25', dayOfWeek: 2),
    TimetableEntry(id: '10', subjectName: 'English', teacherName: 'Ms. Patel', room: 'Room 103', startTime: '11:40', endTime: '12:25', dayOfWeek: 2),
    // Wednesday
    TimetableEntry(id: '11', subjectName: 'Computer Science', teacherName: 'Mr. Iyer', room: 'Computer Lab', startTime: '08:00', endTime: '08:45', dayOfWeek: 3),
    TimetableEntry(id: '12', subjectName: 'Mathematics', teacherName: 'Mrs. Sharma', room: 'Room 101', startTime: '08:50', endTime: '09:35', dayOfWeek: 3),
    TimetableEntry(id: '13', subjectName: 'History', teacherName: 'Mrs. Reddy', room: 'Room 105', startTime: '09:50', endTime: '10:35', dayOfWeek: 3),
    TimetableEntry(id: '14', subjectName: 'Physics', teacherName: 'Mr. Verma', room: 'Lab 1', startTime: '10:40', endTime: '11:25', dayOfWeek: 3),
    TimetableEntry(id: '15', subjectName: 'English', teacherName: 'Ms. Patel', room: 'Room 103', startTime: '11:40', endTime: '12:25', dayOfWeek: 3),
    // Thursday
    TimetableEntry(id: '16', subjectName: 'Chemistry', teacherName: 'Dr. Gupta', room: 'Lab 2', startTime: '08:00', endTime: '08:45', dayOfWeek: 4),
    TimetableEntry(id: '17', subjectName: 'English', teacherName: 'Ms. Patel', room: 'Room 103', startTime: '08:50', endTime: '09:35', dayOfWeek: 4),
    TimetableEntry(id: '18', subjectName: 'Mathematics', teacherName: 'Mrs. Sharma', room: 'Room 101', startTime: '09:50', endTime: '10:35', dayOfWeek: 4),
    TimetableEntry(id: '19', subjectName: 'Computer Science', teacherName: 'Mr. Iyer', room: 'Computer Lab', startTime: '10:40', endTime: '11:25', dayOfWeek: 4),
    TimetableEntry(id: '20', subjectName: 'History', teacherName: 'Mrs. Reddy', room: 'Room 105', startTime: '11:40', endTime: '12:25', dayOfWeek: 4),
    // Friday
    TimetableEntry(id: '21', subjectName: 'Physics', teacherName: 'Mr. Verma', room: 'Lab 1', startTime: '08:00', endTime: '08:45', dayOfWeek: 5),
    TimetableEntry(id: '22', subjectName: 'Chemistry', teacherName: 'Dr. Gupta', room: 'Lab 2', startTime: '08:50', endTime: '09:35', dayOfWeek: 5),
    TimetableEntry(id: '23', subjectName: 'Computer Science', teacherName: 'Mr. Iyer', room: 'Computer Lab', startTime: '09:50', endTime: '10:35', dayOfWeek: 5),
    TimetableEntry(id: '24', subjectName: 'Mathematics', teacherName: 'Mrs. Sharma', room: 'Room 101', startTime: '10:40', endTime: '11:25', dayOfWeek: 5),
    TimetableEntry(id: '25', subjectName: 'History', teacherName: 'Mrs. Reddy', room: 'Room 105', startTime: '11:40', endTime: '12:25', dayOfWeek: 5),
  ];

  static final announcements = [
    Announcement(
      id: '1',
      title: 'Annual Sports Day',
      body: 'The Annual Sports Day will be held on April 15, 2026. All students are requested to register for events by April 5th. Practice sessions begin next week.',
      author: 'Principal',
      date: DateTime(2026, 3, 29),
      isImportant: true,
    ),
    Announcement(
      id: '2',
      title: 'Science Exhibition',
      body: 'Students interested in participating in the Science Exhibition should submit their project proposals to their respective science teachers by April 10th.',
      author: 'Science Department',
      date: DateTime(2026, 3, 28),
    ),
    Announcement(
      id: '3',
      title: 'Parent-Teacher Meeting',
      body: 'The PTM for Class 10 is scheduled for April 3, 2026, from 10:00 AM to 1:00 PM. Parents are requested to attend.',
      author: 'Administration',
      date: DateTime(2026, 3, 27),
      isImportant: true,
    ),
    Announcement(
      id: '4',
      title: 'Library Book Return',
      body: 'All borrowed books must be returned to the library by March 31st. Late returns will incur a fine of ₹5 per day.',
      author: 'Library',
      date: DateTime(2026, 3, 26),
    ),
    Announcement(
      id: '5',
      title: 'Holiday Notice',
      body: 'The school will remain closed on April 14th on account of Ambedkar Jayanti. Regular classes will resume on April 15th.',
      author: 'Administration',
      date: DateTime(2026, 3, 25),
    ),
  ];
}
