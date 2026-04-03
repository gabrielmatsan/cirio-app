import 'package:flutter_test/flutter_test.dart';

import 'package:cirio_app/main.dart';

void main() {
  testWidgets('App renders map page', (WidgetTester tester) async {
    await tester.pumpWidget(const CirioApp());
    expect(find.text('Círio de Nazaré'), findsOneWidget);
  });
}
