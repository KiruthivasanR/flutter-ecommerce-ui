import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('App loads with Fashion and Grocery tabs', (tester) async {
    await tester.pumpWidget(const LuxeCommerceApp());
    await tester.pump();

    expect(find.text('Fashion'), findsOneWidget);
    expect(find.text('Grocery'), findsOneWidget);
  });
}
