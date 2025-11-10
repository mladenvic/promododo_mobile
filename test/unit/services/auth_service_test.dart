import 'package:flutter_test/flutter_test.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';

import '../../../lib/services/auth_service.dart';
import '../../fixtures/test_data.dart';

void main() {
  group('AuthService Tests', () {
    late AuthService authService;
    late MockFirebaseAuth mockAuth;
    late FakeFirebaseFirestore mockFirestore;

    setUp(() {
      mockAuth = MockFirebaseAuth();
      mockFirestore = FakeFirebaseFirestore();
      authService = AuthService();
    });

    group('Email Authentication', () {
      test('should sign in with valid email and password', () async {
        // Arrange
        const email = 'test@promododo.com';
        const password = 'password123';

        // Act & Assert
        expect(
          () => authService.signInWithEmailAndPassword(
            email: email,
            password: password,
          ),
          returnsNormally,
        );
      });

      test('should throw exception for invalid email', () async {
        // Arrange
        const email = 'invalid-email';
        const password = 'password123';

        // Act & Assert
        expect(
          () => authService.signInWithEmailAndPassword(
            email: email,
            password: password,
          ),
          throwsA(isA<FirebaseAuthException>()),
        );
      });

      test('should create user with email and password', () async {
        // Arrange
        const email = 'newuser@promododo.com';
        const password = 'SecurePass123!';
        const displayName = 'New User';

        // Act & Assert
        expect(
          () => authService.createUserWithEmailAndPassword(
            email: email,
            password: password,
            displayName: displayName,
          ),
          returnsNormally,
        );
      });

      test('should throw exception for weak password', () async {
        // Arrange
        const email = 'test@promododo.com';
        const password = '123';
        const displayName = 'Test User';

        // Act & Assert
        expect(
          () => authService.createUserWithEmailAndPassword(
            email: email,
            password: password,
            displayName: displayName,
          ),
          throwsA(isA<Exception>()),
        );
      });

      test('should send password reset email', () async {
        // Arrange
        const email = 'test@promododo.com';

        // Act & Assert
        expect(
          () => authService.sendPasswordResetEmail(email),
          returnsNormally,
        );
      });

      test('should throw exception for invalid email in password reset', () async {
        // Arrange
        const email = 'invalid-email';

        // Act & Assert
        expect(
          () => authService.sendPasswordResetEmail(email),
          throwsA(isA<FirebaseAuthException>()),
        );
      });
    });

    group('Google Authentication', () {
      test('should sign in with Google', () async {
        // Act & Assert
        expect(
          () => authService.signInWithGoogle(),
          returnsNormally,
        );
      });
    });

    group('Phone Authentication', () {
      test('should verify phone number with valid South African number', () async {
        // Arrange
        const phoneNumber = '+27123456789';
        bool codeSentCalled = false;
        bool verificationFailedCalled = false;

        // Act
        await authService.verifyPhoneNumber(
          phoneNumber: phoneNumber,
          verificationCompleted: (credential) {},
          verificationFailed: (exception) {
            verificationFailedCalled = true;
          },
          codeSent: (verificationId, resendToken) {
            codeSentCalled = true;
          },
          codeAutoRetrievalTimeout: (verificationId) {},
        );

        // Assert
        expect(codeSentCalled, isTrue);
        expect(verificationFailedCalled, isFalse);
      });

      test('should fail verification for invalid phone number', () async {
        // Arrange
        const phoneNumber = 'invalid-phone';
        bool verificationFailedCalled = false;

        // Act
        await authService.verifyPhoneNumber(
          phoneNumber: phoneNumber,
          verificationCompleted: (credential) {},
          verificationFailed: (exception) {
            verificationFailedCalled = true;
          },
          codeSent: (verificationId, resendToken) {},
          codeAutoRetrievalTimeout: (verificationId) {},
        );

        // Assert
        expect(verificationFailedCalled, isTrue);
      });
    });

    group('User Profile Management', () {
      test('should get user profile for existing user', () async {
        // Arrange
        const userId = 'test_user_123';

        // Act
        final profile = await authService.getUserProfile(userId);

        // Assert
        expect(profile, isNotNull);
        expect(profile?.id, equals(userId));
        expect(profile?.email, equals('test@promododo.com'));
      });

      test('should return null for non-existing user', () async {
        // Arrange
        const userId = 'non_existing_user';

        // Act
        final profile = await authService.getUserProfile(userId);

        // Assert
        expect(profile, isNull);
      });

      test('should update user profile in Firestore', () async {
        // Arrange
        final profile = TestData.testUser;

        // Act & Assert
        expect(
          () => authService.updateUserProfileInFirestore(profile),
          returnsNormally,
        );
      });

      test('should update user display name and photo URL', () async {
        // Arrange
        const displayName = 'Updated Name';
        const photoURL = 'https://example.com/new-photo.jpg';

        // Act & Assert
        expect(
          () => authService.updateUserProfile(
            displayName: displayName,
            photoURL: photoURL,
          ),
          returnsNormally,
        );
      });
    });

    group('Account Management', () {
      test('should sign out user', () async {
        // Act & Assert
        expect(
          () => authService.signOut(),
          returnsNormally,
        );
      });

      test('should delete user account', () async {
        // Act & Assert
        expect(
          () => authService.deleteAccount(),
          returnsNormally,
        );
      });
    });

    group('Error Handling', () {
      test('should handle Firebase auth exceptions correctly', () {
        // Arrange
        final authService = AuthService();

        // Test invalid email
        expect(
          authService.signInWithEmailAndPassword(
            email: 'invalid-email',
            password: 'password',
          ),
          throwsA(isA<String>()),
        );

        // Test user not found
        expect(
          authService.signInWithEmailAndPassword(
            email: 'nonexistent@example.com',
            password: 'password',
          ),
          throwsA(contains('No user found')),
        );
      });

      test('should provide appropriate error messages', () {
        final authService = AuthService();

        // Test each error code
        expect(
          authService.signInWithEmailAndPassword(
            email: 'test@example.com',
            password: 'wrong-password',
          ),
          throwsA(contains('Wrong password')),
        );
      });
    });
  });
}