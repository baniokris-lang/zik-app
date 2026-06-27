import 'package:flutter_test/flutter_test.dart';
import 'package:zik_app/main.dart';

void main() {
  testWidgets('ZIK app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const ZikApp());
    expect(find.text('ZIK'), findsOneWidget);
  });
}
