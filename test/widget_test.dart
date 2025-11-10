import 'package:flutter_test/flutter_test.dart';
import 'package:product_quote_builder/main.dart';
import 'package:product_quote_builder/screens/quote_builder_screen.dart';

void main() {
  testWidgets('App builds QuoteBuilderScreen', (tester) async {
    await tester.pumpWidget(const QuoteApp());
    expect(find.byType(QuoteBuilderScreen), findsOneWidget);
  });
}
