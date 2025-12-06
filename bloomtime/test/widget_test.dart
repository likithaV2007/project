// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bloomtime/main.dart';

void main() {
  testWidgets('BloomTime app widget creation', (WidgetTester tester) async {
    // Test that the app widget can be created without errors
    const app = BloomTimeApp();
    expect(app, isNotNull);
    expect(app.runtimeType, BloomTimeApp);
  });
}
