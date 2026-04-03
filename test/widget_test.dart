import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_app/src/app/app.dart';

void main() {
  testWidgets('Splash screen is shown on startup', (WidgetTester tester) async {
    await tester.pumpWidget(const UberCloneApp());

    expect(find.text('MoveNow'), findsOneWidget);
    expect(find.text('Tu viaje empieza aqui'), findsOneWidget);
  });
}
