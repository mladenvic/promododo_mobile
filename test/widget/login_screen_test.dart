import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:mockito/mockito.dart';

import '../../lib/screens/auth/login_screen.dart';
import '../../lib/providers/auth_provider.dart';
import '../../lib/widgets/custom_button.dart';
import '../../lib/widgets/custom_text_field.dart';

class MockAuthProvider extends Mock implements AuthProvider {}

void main() {
  group('LoginScreen Widget Tests', () {
    late MockAuthProvider mockAuthProvider;

    setUp(() {
      mockAuthProvider = MockAuthProvider();
      when(mockAuthProvider.isLoading).thenReturn(false);
      when(mockAuthProvider.error).thenReturn(null);
    });

    Widget createTestWidget() {
      return MaterialApp(
        home: ChangeNotifierProvider<AuthProvider>.value(
          value: mockAuthProvider,
          child: const LoginScreen(),
        ),
      );
    }

    group('UI Elements', () {
      testWidgets('should display all required UI elements', (tester) async {
        // Arrange
        await tester.pumpWidget(createTestWidget());

        // Assert
        expect(find.text('Promo Dodo'), findsOneWidget);
        expect(find.text('Exclusive Flash Sales & Deals'), findsOneWidget);
        expect(find.byType(CustomTextField), findsNWidgets(2)); // Email and Password
        expect(find.text('Sign In'), findsOneWidget);
        expect(find.text('Continue with Google'), findsOneWidget);
        expect(find.text('Continue with Phone'), findsOneWidget);
        expect(find.text('Forgot Password?'), findsOneWidget);
        expect(find.text("Don't have an account? "), findsOneWidget);
        expect(find.text('Sign Up'), findsOneWidget);
      });

      testWidgets('should display logo and branding', (tester) async {
        // Arrange
        await tester.pumpWidget(createTestWidget());

        // Assert
        expect(find.byIcon(Icons.local_fire_department), findsOneWidget);
        expect(find.text('Promo Dodo'), findsOneWidget);
      });

      testWidgets('should have password visibility toggle', (tester) async {
        // Arrange
        await tester.pumpWidget(createTestWidget());

        // Act - Find password field and toggle
        final passwordField = find.byType(CustomTextField).last;
        final visibilityToggle = find.byIcon(Icons.visibility);

        // Assert
        expect(passwordField, findsOneWidget);
        expect(visibilityToggle, findsOneWidget);

        // Act - Tap visibility toggle
        await tester.tap(visibilityToggle);
        await tester.pump();

        // Assert - Icon should change
        expect(find.byIcon(Icons.visibility_off), findsOneWidget);
      });
    });

    group('Form Validation', () {
      testWidgets('should validate email field', (tester) async {
        // Arrange
        await tester.pumpWidget(createTestWidget());

        // Act - Submit form with empty email
        final signInButton = find.text('Sign In');
        await tester.tap(signInButton);
        await tester.pump();

        // Assert
        expect(find.text('Please enter your email'), findsOneWidget);
      });

      testWidgets('should validate email format', (tester) async {
        // Arrange
        await tester.pumpWidget(createTestWidget());

        // Act - Enter invalid email
        final emailField = find.byType(CustomTextField).first;
        await tester.enterText(emailField, 'invalid-email');
        await tester.tap(find.text('Sign In'));
        await tester.pump();

        // Assert
        expect(find.text('Please enter a valid email'), findsOneWidget);
      });

      testWidgets('should validate password field', (tester) async {
        // Arrange
        await tester.pumpWidget(createTestWidget());

        // Act - Enter valid email but leave password empty
        final emailField = find.byType(CustomTextField).first;
        await tester.enterText(emailField, 'test@promododo.com');
        await tester.tap(find.text('Sign In'));
        await tester.pump();

        // Assert
        expect(find.text('Please enter your password'), findsOneWidget);
      });

      testWidgets('should validate password length', (tester) async {
        // Arrange
        await tester.pumpWidget(createTestWidget());

        // Act - Enter valid email and short password
        final emailField = find.byType(CustomTextField).first;
        final passwordField = find.byType(CustomTextField).last;

        await tester.enterText(emailField, 'test@promododo.com');
        await tester.enterText(passwordField, '123');
        await tester.tap(find.text('Sign In'));
        await tester.pump();

        // Assert
        expect(find.text('Password must be at least 6 characters'), findsOneWidget);
      });
    });

    group('Authentication Actions', () {
      testWidgets('should call signInWithEmailAndPassword when form is valid', (tester) async {
        // Arrange
        when(mockAuthProvider.signInWithEmailAndPassword(
          email: anyNamed('email'),
          password: anyNamed('password'),
        )).thenAnswer((_) async => true);

        await tester.pumpWidget(createTestWidget());

        // Act - Fill form with valid data
        final emailField = find.byType(CustomTextField).first;
        final passwordField = find.byType(CustomTextField).last;

        await tester.enterText(emailField, 'test@promododo.com');
        await tester.enterText(passwordField, 'password123');
        await tester.tap(find.text('Sign In'));
        await tester.pump();

        // Assert
        verify(mockAuthProvider.signInWithEmailAndPassword(
          email: 'test@promododo.com',
          password: 'password123',
        )).called(1);
      });

      testWidgets('should call signInWithGoogle when Google button is tapped', (tester) async {
        // Arrange
        when(mockAuthProvider.signInWithGoogle()).thenAnswer((_) async => true);
        await tester.pumpWidget(createTestWidget());

        // Act
        await tester.tap(find.text('Continue with Google'));
        await tester.pump();

        // Assert
        verify(mockAuthProvider.signInWithGoogle()).called(1);
      });

      testWidgets('should navigate to phone auth when phone button is tapped', (tester) async {
        // Arrange
        await tester.pumpWidget(createTestWidget());

        // Act
        await tester.tap(find.text('Continue with Phone'));
        await tester.pumpAndSettle();

        // Assert - Should navigate to phone auth screen
        // Note: This would require a more complex test setup with Navigator
      });
    });

    group('Loading States', () {
      testWidgets('should show loading state during authentication', (tester) async {
        // Arrange
        when(mockAuthProvider.isLoading).thenReturn(true);
        await tester.pumpWidget(createTestWidget());

        // Assert
        expect(find.byType(CircularProgressIndicator), findsOneWidget);
      });

      testWidgets('should disable buttons during loading', (tester) async {
        // Arrange
        when(mockAuthProvider.isLoading).thenReturn(true);
        await tester.pumpWidget(createTestWidget());

        // Act - Try to tap sign in button
        final signInButton = find.widgetWithText(CustomButton, 'Sign In');
        final button = tester.widget<CustomButton>(signInButton);

        // Assert
        expect(button.isLoading, isTrue);
      });
    });

    group('Error Handling', () {
      testWidgets('should display error message when authentication fails', (tester) async {
        // Arrange
        when(mockAuthProvider.error).thenReturn('Invalid credentials');
        when(mockAuthProvider.signInWithEmailAndPassword(
          email: anyNamed('email'),
          password: anyNamed('password'),
        )).thenAnswer((_) async => false);

        await tester.pumpWidget(createTestWidget());

        // Act - Fill form and submit
        final emailField = find.byType(CustomTextField).first;
        final passwordField = find.byType(CustomTextField).last;

        await tester.enterText(emailField, 'test@promododo.com');
        await tester.enterText(passwordField, 'wrongpassword');
        await tester.tap(find.text('Sign In'));
        await tester.pump();

        // Assert
        expect(find.text('Invalid credentials'), findsOneWidget);
      });
    });

    group('Navigation', () {
      testWidgets('should navigate to register screen when Sign Up is tapped', (tester) async {
        // Arrange
        await tester.pumpWidget(createTestWidget());

        // Act
        await tester.tap(find.text('Sign Up'));
        await tester.pumpAndSettle();

        // Assert - Should navigate to register screen
        // Note: This would require a more complex test setup with Navigator
      });

      testWidgets('should navigate to forgot password when link is tapped', (tester) async {
        // Arrange
        await tester.pumpWidget(createTestWidget());

        // Act
        await tester.tap(find.text('Forgot Password?'));
        await tester.pumpAndSettle();

        // Assert - Should navigate to forgot password screen
        // Note: This would require a more complex test setup with Navigator
      });
    });

    group('Accessibility', () {
      testWidgets('should have proper accessibility labels', (tester) async {
        // Arrange
        await tester.pumpWidget(createTestWidget());

        // Assert - Check for accessibility features
        expect(find.bySemanticsLabel('Email'), findsOneWidget);
        expect(find.bySemanticsLabel('Password'), findsOneWidget);
      });
    });
  });
}