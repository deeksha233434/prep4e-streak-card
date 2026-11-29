import 'package:flutter_test/flutter_test.dart';
import 'package:prep4e_streak_card/main.dart';

void main() {
  testWidgets('Streak card renders initial values', (WidgetTester tester) async {
    await tester.pumpWidget(const Prep4EStreakApp());

    expect(find.text('Prep4E Practice Streak'), findsOneWidget);
    expect(find.text('5 days'), findsOneWidget);
    expect(find.text('7 days'), findsOneWidget);
  });
}
