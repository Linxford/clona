import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:clona/main.dart';

void main() {
  testWidgets('Clona app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ProviderScope(child: ClonaApp()));

    // Verify that the app title is shown
    expect(find.text('Clona'), findsOneWidget);
    
    // Verify that the download button is present
    expect(find.byIcon(Icons.cloud_download), findsOneWidget);
  });
}