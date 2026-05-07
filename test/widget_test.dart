import 'package:flutter_test/flutter_test.dart';
import 'package:bet_sport/app.dart';

void main() {
  testWidgets('BetSport app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const BetSportApp());
    expect(find.text('BetSport'), findsOneWidget);
  });
}
