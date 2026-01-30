import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
// import 'package:vag2_app/main.dart';
import 'package:vag2_app/views/auth/login_screen.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';  // Add this import

void main() {
  testWidgets('Login screen renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));

    // Verify essential widgets are present
    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.byType(PlatformTextField), findsNWidgets(2));
    expect(find.text('Forgot Password?'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);
  });

  testWidgets('Password visibility toggle works', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
    
    // Find password field and visibility icon
    final visibilityIcon = find.byIcon(Icons.visibility_off_outlined);
    expect(visibilityIcon, findsOneWidget);
    
    // Tap visibility icon and verify it changes
    await tester.tap(visibilityIcon);
    await tester.pump();
    expect(find.byIcon(Icons.visibility_outlined), findsOneWidget);
  });
}
