import 'package:flutter_test/flutter_test.dart';

import 'package:school_app/main.dart';

void main() {
  testWidgets('App renders splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const SchoolApp());

    // Splash screen shows first
    expect(find.text('School App'), findsOneWidget);
    expect(find.text('Learn • Grow • Excel'), findsOneWidget);
  });
}
