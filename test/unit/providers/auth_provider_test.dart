import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../lib/providers/auth_provider.dart';
import '../../../lib/models/user_profile.dart';
import '../../mocks/mock_auth_service.dart';
import '../../fixtures/test_data.dart';

void main() {
  group('AuthProvider Tests', () {
    late AuthProvider authProvider;
    late MockAuthService mockAuthService;

    setUp(() {
      mockAuthService = MockAuthService();
      authProvider = AuthProvider();
    });

    tearDown(() {
      authProvider.dispose();
    });

    group('Authentication State', () {
      test('should initialize with no authenticated user', () {
        // Assert
        expect(authProvider.user, isNull);
        expect(authProvider.isAuthenticated, isFalse);
        expect(authProvider.isLoading, isFalse);
        expect(authProvider.error, isNull);
      });

      test('should update state when user signs in', () async {
        // Act
        final result = await authProvider.signInWithEmailAndPassword(
          email: 'test@promododo.com',
          password: 'password123',
        );

        // Assert
        expect(result, isTrue);
        expect(authProvider.isLoading, isFalse);
        expect(authProvider.error, isNull);
      });

      test('should handle sign in failure', () async {
        // Act
        final result = await authProvider.signInWithEmailAndPassword(
          email: 'invalid@example.com',
          password: 'wrongpassword',
        );

        // Assert
        expect(result, isFalse);
        expect(authProvider.error, isNotNull);
        expect(authProvider.isLoading, isFalse);
      });
    });

    group('User Registration', () {
      test('should successfully create new user account', () async {
        // Act
        final result = await authProvider.createUserWithEmailAndPassword(
          email: 'newuser@promododo.com',
          password: 'SecurePass123!',
          displayName: 'New User',
        );

        // Assert
        expect(result, isTrue);
        expect(authProvider.isLoading, isFalse);
        expect(authProvider.error, isNull);
      });

      test('should handle registration failure', () async {
        // Act
        final result = await authProvider.createUserWithEmailAndPassword(
          email: 'test@promododo.com', // Existing email
          password: 'password123',
          displayName: 'Test User',
        );

        // Assert
        expect(result, isFalse);
        expect(authProvider.error, isNotNull);
      });
    });

    group('Google Sign In', () {
      test('should successfully sign in with Google', () async {
        // Act
        final result = await authProvider.signInWithGoogle();

        // Assert
        expect(result, isTrue);
        expect(authProvider.isLoading, isFalse);
        expect(authProvider.error, isNull);
      });
    });

    group('Phone Authentication', () {
      test('should verify phone number successfully', () async {
        // Arrange
        bool codeSentCalled = false;
        bool errorCalled = false;

        // Act
        await authProvider.verifyPhoneNumber(
          phoneNumber: '+27123456789',
          onCodeSent: (verificationId, resendToken) {
            codeSentCalled = true;
          },
          onError: (error) {
            errorCalled = true;
          },
        );

        // Assert
        expect(codeSentCalled, isTrue);
        expect(errorCalled, isFalse);
        expect(authProvider.isLoading, isFalse);
      });

      test('should handle phone verification failure', () async {
        // Arrange
        bool errorCalled = false;

        // Act
        await authProvider.verifyPhoneNumber(
          phoneNumber: 'invalid-phone',
          onCodeSent: (verificationId, resendToken) {},
          onError: (error) {
            errorCalled = true;
          },
        );

        // Assert
        expect(errorCalled, isTrue);
        expect(authProvider.error, isNotNull);
      });
    });

    group('Profile Management', () {
      test('should update user profile successfully', () async {
        // Arrange
        final profile = TestData.testUser;

        // Act
        await authProvider.updateUserProfile(profile);

        // Assert
        expect(authProvider.userProfile, equals(profile));
        expect(authProvider.isLoading, isFalse);
        expect(authProvider.error, isNull);
      });

      test('should update display name', () async {
        // Arrange
        const newDisplayName = 'Updated Name';

        // Act
        await authProvider.updateDisplayName(newDisplayName);

        // Assert
        expect(authProvider.isLoading, isFalse);
        expect(authProvider.error, isNull);
      });

      test('should update photo URL', () async {
        // Arrange
        const newPhotoURL = 'https://example.com/new-photo.jpg';

        // Act
        await authProvider.updatePhotoURL(newPhotoURL);

        // Assert
        expect(authProvider.isLoading, isFalse);
        expect(authProvider.error, isNull);
      });
    });

    group('Password Reset', () {
      test('should send password reset email successfully', () async {
        // Act
        await authProvider.sendPasswordResetEmail('test@promododo.com');

        // Assert
        expect(authProvider.isLoading, isFalse);
        expect(authProvider.error, isNull);
      });

      test('should handle password reset failure', () async {
        // Act & Assert
        expect(
          () => authProvider.sendPasswordResetEmail('invalid-email'),
          throwsA(isA<Exception>()),
        );
      });
    });

    group('Account Management', () {
      test('should sign out successfully', () async {
        // Act
        await authProvider.signOut();

        // Assert
        expect(authProvider.user, isNull);
        expect(authProvider.userProfile, isNull);
        expect(authProvider.isAuthenticated, isFalse);
        expect(authProvider.isLoading, isFalse);
      });

      test('should delete account successfully', () async {
        // Act
        await authProvider.deleteAccount();

        // Assert
        expect(authProvider.user, isNull);
        expect(authProvider.userProfile, isNull);
        expect(authProvider.isAuthenticated, isFalse);
        expect(authProvider.isLoading, isFalse);
      });
    });

    group('Loading States', () {
      test('should set loading state during operations', () async {
        // Arrange
        bool wasLoading = false;

        // Monitor loading state
        authProvider.addListener(() {
          if (authProvider.isLoading) {
            wasLoading = true;
          }
        });

        // Act
        await authProvider.signInWithEmailAndPassword(
          email: 'test@promododo.com',
          password: 'password123',
        );

        // Assert
        expect(wasLoading, isTrue);
        expect(authProvider.isLoading, isFalse);
      });
    });

    group('Error Handling', () {
      test('should clear error when clearError is called', () async {
        // Arrange - Create an error first
        await authProvider.signInWithEmailAndPassword(
          email: 'invalid@example.com',
          password: 'wrongpassword',
        );
        expect(authProvider.error, isNotNull);

        // Act
        authProvider.clearError();

        // Assert
        expect(authProvider.error, isNull);
      });

      test('should set appropriate error messages', () async {
        // Act
        await authProvider.signInWithEmailAndPassword(
          email: 'nonexistent@example.com',
          password: 'password',
        );

        // Assert
        expect(authProvider.error, isNotNull);
        expect(authProvider.error, contains('user-not-found'));
      });
    });
  });
}