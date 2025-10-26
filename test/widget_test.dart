// This is a basic Flutter widget test.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:contentflow_pro/main.dart';

void main() {
  testWidgets('App loads correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ContentflowProApp());

    // Verify that splash screen elements are present
    expect(find.text('Contentflow Pro'), findsOneWidget);
  });
}
