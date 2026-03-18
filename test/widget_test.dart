import 'package:flutter_test/flutter_test.dart';

import 'package:bottomnav_app/main.dart';

void main() {
  testWidgets('home detail route stays within the shell flow', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Welcome to the Home Screen!'), findsOneWidget);
    expect(find.text('Go to Details'), findsOneWidget);

    await tester.tap(find.text('Go to Details'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome to the Details Screen!'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
  });
}
