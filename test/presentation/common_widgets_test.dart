import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab_4/core/utils/price_formatter.dart';
import 'package:lab_4/presentation/widgets/common/error_view.dart';
import 'package:lab_4/presentation/widgets/common/loading_view.dart';
import 'package:lab_4/presentation/widgets/common/price_text.dart';
import 'package:lab_4/presentation/widgets/product/add_to_cart_button.dart';

Widget wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  test('formatPrice uses the currency symbol', () {
    expect(formatPrice(39.99, 'USD'), r'$39.99');
    expect(formatPrice(45, 'EUR'), '€45.00');
    expect(formatPrice(10, 'MDL'), 'MDL 10.00');
  });

  testWidgets('PriceText renders the formatted price', (tester) async {
    await tester.pumpWidget(
      wrap(const PriceText(price: 80, currency: 'USD', style: TextStyle())),
    );

    expect(find.text(r'$80.00'), findsOneWidget);
  });

  testWidgets('LoadingView shows a spinner and the message', (tester) async {
    await tester.pumpWidget(wrap(const LoadingView(message: 'Loading...')));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Loading...'), findsOneWidget);
  });

  testWidgets('ErrorView shows the message and calls onAction', (tester) async {
    var retries = 0;
    await tester.pumpWidget(
      wrap(ErrorView(message: 'No internet', onAction: () => retries++)),
    );

    expect(find.text('No internet'), findsOneWidget);
    await tester.tap(find.text('Try again'));
    expect(retries, 1);
  });

  testWidgets('ErrorView hides the button without onAction', (tester) async {
    await tester.pumpWidget(wrap(const ErrorView(message: 'Not found')));

    expect(find.text('Try again'), findsNothing);
  });

  testWidgets('AddToCartButton uses the label from the API', (tester) async {
    await tester.pumpWidget(
      wrap(const AddToCartButton(label: 'Buy now', enabled: false)),
    );

    expect(find.text('Buy now'), findsOneWidget);
    final button = tester.widget<TextButton>(find.byType(TextButton));
    expect(button.onPressed, isNull);
  });
}
