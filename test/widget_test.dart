import 'package:flutter_test/flutter_test.dart';

import 'package:school_app/main.dart';

void main() {
  testWidgets('App renders login screen', (WidgetTester tester) async {
    await tester.pumpWidget(const SchoolApp());

    expect(find.text('School App'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);
  });
}
