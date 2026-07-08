import 'package:flutter_test/flutter_test.dart';

import 'package:uiactivity/main.dart';

void main() {
  testWidgets('Southend dashboard shows header and assignments',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Southend Contractors'), findsOneWidget);
    expect(find.text('My Assignments'), findsOneWidget);
    expect(find.text('My Items'), findsOneWidget);
    expect(find.text('My Carts'), findsOneWidget);
    expect(find.text('Dashboard'), findsOneWidget);
  });
}
