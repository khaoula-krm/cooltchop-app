import 'package:flutter_test/flutter_test.dart';
import 'package:elara/main.dart';

void main() {
  testWidgets('App loads correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const elaraApp());
    expect(find.text('Commandes'), findsOneWidget);
  });
}
