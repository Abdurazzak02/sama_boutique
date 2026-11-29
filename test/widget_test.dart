import 'package:flutter_test/flutter_test.dart';

import 'package:sama_boutique/main.dart';

void main() {
  testWidgets('L\'application démarre sur la boutique', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Sama Boutique'), findsOneWidget);
  });
}
