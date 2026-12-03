import 'package:flutter_test/flutter_test.dart';
import 'package:madridista/main.dart';

void main() {
  testWidgets('MadridistaApp arranca sin fallar', (WidgetTester tester) async {
    await tester.pumpWidget(const MadridistaApp());
    expect(find.byType(MadridistaApp), findsOneWidget);
  });
}