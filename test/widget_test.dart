import 'package:flutter_test/flutter_test.dart';
import 'package:veloura/main.dart';

void main() {
  testWidgets('Veloura smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const VelouraApp());
  });
}
