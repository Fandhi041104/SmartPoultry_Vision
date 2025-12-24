import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_poultry_vision/main.dart';

void main() {
  testWidgets('Login screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp(isLoggedIn: false));

    // Verify that login screen is displayed
    expect(find.text('Broiler Monitor'), findsOneWidget);
    expect(find.text('Sistem Monitoring Kesehatan Ayam Broiler'), findsOneWidget);
    
    // Verify email and password fields exist
    expect(find.byType(TextFormField), findsNWidgets(2));
    
    // Verify login button exists
    expect(find.text('Login'), findsOneWidget);
  });

  testWidgets('Dashboard screen smoke test', (WidgetTester tester) async {
    // Build our app with logged in state
    await tester.pumpWidget(const MyApp(isLoggedIn: true));

    // Verify that dashboard is displayed
    expect(find.text('Dashboard'), findsOneWidget);
    expect(find.text('Selamat Datang'), findsOneWidget);
  });
}