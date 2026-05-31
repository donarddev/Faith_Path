import 'package:flutter_test/flutter_test.dart';
import 'package:faith_path/core/constants/app_strings.dart';
import 'package:faith_path/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

void main() {
  testWidgets('App theme and strings are configured', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const Scaffold(
          body: Center(child: Text(AppStrings.appName)),
        ),
      ),
    );

    expect(find.text('FaithPath'), findsOneWidget);
  });
}
