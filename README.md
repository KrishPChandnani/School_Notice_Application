# 🎓 School App

A modern, role-based school management app built with **Flutter** and **Material 3**. Supports three user roles — **Student**, **Teacher**, and **Parent** — each with a tailored dashboard and unique set of features.

---

## 📱 Screens

| # | Screen | Description |
|---|--------|-------------|
| 1 | **Splash Screen** | Animated school logo with elastic scale effect and tagline "Learn • Grow • Excel" |
| 2 | **Login** | Role selector (Student/Teacher/Parent), email & password with validation, animated slide-up form |
| 3 | **Student Home** | Welcome card, quick stats (attendance %, upcoming classes, GPA), today's schedule, announcements |
| 4 | **Teacher Home** | Welcome card with subject & employee ID, quick stats, today's teaching schedule, class management |
| 5 | **Timetable** | Monday–Friday tabs, color-coded class cards, "NOW" badge on current class, auto-refreshes live |
| 6 | **Grades** | Overall average circle, exam filter chips, color-coded legend (90%+ green → <60% red), grade cards with progress bars |
| 7 | **Attendance** | Overall % indicator, subject-wise breakdown bars, filter chips (Present/Absent/Late/Excused), daily records |
| 8 | **Mark Attendance** | Date picker, class dropdown, per-student toggles, "All Present/Absent" quick actions, confirmation dialog |
| 9 | **Announcements** | Card list with "Important" red badges, detail bottom sheet, teachers can create new announcements |
| 10 | **Students List** | Search by name/roll number, student count chip, tap for detail modal with grades + attendance |
| 11 | **Notifications** | Role-aware feed — teachers see academic alerts, students/parents see results & updates |
| 12 | **Profile** | Role-specific info display, settings toggles, sign-out with confirmation |

> 📸 **To add screenshots:** Run the app, capture each screen, save as PNG in `screenshots/` folder (e.g. `splash.png`, `login.png`, `student_home.png`), and push.

---

## ✨ Features

### 🔐 Authentication & Roles
- Role selector (Student / Teacher / Parent) with animated toggle
- Email & password validation with real-time error messages
- Haptic feedback on login
- Form inputs disabled during loading state
- Forgot Password flow with reset link
- Contact Admin dialog with school contact info

### 🏠 Role-Based Dashboards
| Feature | Student | Teacher | Parent |
|---------|:-------:|:-------:|:------:|
| Personalized home page | ✅ | ✅ | ✅ |
| Timetable / Schedule | ✅ | ✅ | — |
| Grades | ✅ | — | ✅ |
| Attendance history | ✅ | — | ✅ |
| Mark attendance | — | ✅ | — |
| Student management | — | ✅ | — |
| Create announcements | — | ✅ | — |
| Profile & settings | ✅ | ✅ | ✅ |

### 📊 Grades
- Overall average with circular progress indicator
- Exam filter chips (All, Mid-Term, Final, etc.)
- Color-coded performance legend (green 90%+, blue 75-89%, orange 60-74%, red <60%)
- Individual grade cards with subject, marks, percentage, and letter grade
- Progress bar per subject

### 📅 Attendance
- Overall attendance percentage with circular indicator
- Subject-wise breakdown with color-coded progress bars
- Status filter chips (Present, Absent, Late, Excused)
- Daily attendance records with status icons
- 75% minimum policy clearly explained
- Scroll position preserved between tab switches

### 🕐 Timetable
- Monday–Friday tab view with today highlighted
- Current class "NOW" badge (auto-refreshes every minute)
- Color-coded subject cards with time, room, and teacher info
- Teachers see only their assigned classes
- Empty state for free days

### ✅ Mark Attendance (Teacher)
- Date picker and class dropdown selector
- Per-student toggle (Present/Absent)
- "All Present" / "All Absent" quick actions with SnackBar feedback
- Summary confirmation dialog before saving
- Haptic feedback on all interactions

### 📢 Announcements
- Full announcement list with "Important" red badge
- Tap to view full detail in modal bottom sheet
- Teachers can create announcements with title, body, and important flag
- "Mark as Important" toggle with explanation subtitle

### 👥 Students List (Teacher)
- Search by name or roll number
- Student count chip in app bar
- Tap to view student detail (grades + attendance) in bottom sheet
- Contextual empty-state messages

### 🔔 Notifications
- Role-aware notification feed
- Teachers see attendance and academic alerts
- Students/Parents see result and attendance updates
- Icon-coded notification types

### 👤 Profile
- Role-aware profile display (Student info vs Teacher info)
- Settings section with toggles
- Sign-out with confirmation dialog

---

## 🎨 Design

- **Material 3** design language throughout
- Custom theme with consistent colors, spacing, shadows, and rounded corners
- Smooth slide and fade page transitions
- Animated splash screen with elastic scale effect
- Subject-specific color coding across timetable, grades, and attendance

---

## 🛠 Tech Stack

- **Flutter** 3.x (Dart ^3.11.4)
- **Material 3** theming
- No external packages — pure Flutter
- Role-based routing via `UserRole` enum + `AppSession` singleton
- `IndexedStack` navigation for page state preservation

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.x+
- Dart ^3.11.4

### Run the app
```bash
git clone https://github.com/KrishPChandnani/School_app.git
cd School_app
flutter pub get
flutter run
```

### Demo Credentials
Any valid email format + any password (4+ characters) will work. Select a role to see its dashboard.

---

## 📁 Project Structure

```
lib/
├── main.dart                    # App entry point
├── models/
│   ├── user_role.dart           # UserRole enum + AppSession
│   ├── student.dart             # Student model
│   ├── teacher.dart             # Teacher model
│   ├── subject.dart             # Subject model
│   ├── grade_record.dart        # Grade record model
│   ├── attendance_record.dart   # Attendance record model
│   ├── timetable_entry.dart     # Timetable entry model
│   └── announcement.dart        # Announcement model
├── data/
│   └── sample_data.dart         # Mock data for all models
├── utils/
│   └── app_theme.dart           # Material 3 theme, colors, shadows
└── screens/
    ├── splash_screen.dart       # Animated splash
    ├── login_screen.dart        # Role-based login
    ├── dashboard_screen.dart    # Bottom nav router per role
    ├── student_home_page.dart   # Student dashboard
    ├── teacher_home_page.dart   # Teacher dashboard
    ├── grades_screen.dart       # Grades with legend
    ├── attendance_screen.dart   # Attendance history
    ├── mark_attendance_screen.dart  # Teacher mark attendance
    ├── timetable_screen.dart    # Weekly timetable
    ├── announcements_screen.dart    # Announcements CRUD
    ├── students_screen.dart     # Teacher's student list
    ├── notifications_screen.dart    # Role-aware notifications
    └── profile_screen.dart      # Profile & settings
```

---

## 📄 License

This project is open source and available under the [MIT License](LICENSE).
