// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:car_builder/main.dart';

void main() {
  testWidgets('Car Builder screen renders with default selections', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const CarBuilderApp());

    // Verify the app bar title and the default color/rim selections show up.
    expect(find.text('Car Builder'), findsOneWidget);
    expect(find.text('Crimson Red • Standard Rims'), findsOneWidget);
  });
}
