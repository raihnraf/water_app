import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:hello_vibe/app.dart';

void main() {
  testWidgets('App launches smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const TkrCustomerApp());
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
