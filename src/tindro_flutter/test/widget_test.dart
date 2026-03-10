import 'package:flutter_test/flutter_test.dart';
import 'package:tindro/app.dart';

void main() {
  testWidgets('Tindro app loads splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const TindroApp());

    // Verify splash text exists
    expect(find.text("India ka Apna Dating App"), findsOneWidget);
  });
}
