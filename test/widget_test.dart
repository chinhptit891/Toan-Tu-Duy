import 'package:flutter_test/flutter_test.dart';
import 'package:tuduynhi/main.dart';

void main() {
  testWidgets('App launches home map screen', (WidgetTester tester) async {
    await tester.pumpWidget(const ToanTuDuyNhiApp());
    expect(find.text('TOAN TU\nDUY'), findsOneWidget);
  });
}
