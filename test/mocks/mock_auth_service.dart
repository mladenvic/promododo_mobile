import 'package:firebase_auth/firebase_auth.dart';
import 'package:mockito/mockito.dart';
import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import '../../lib/services/auth_service.dart';
import '../../lib/models/user_profile.dart';

class MockAuthService extends Mock implements AuthService {
  static final _mockFirebaseAuth = MockFirebaseAuth(
    mockUser: MockUser(
      uid: 'test_user_123',
      email: 'test@promododo.com',
      displayName: 'Test User',
    ),
  );

  @override
  User? get currentUser => _mockFirebaseAuth.currentUser;

  @override
  Stream<User?> get authStateChanges => _mockFirebaseAuth.authStateChanges();

  @override
  Future<UserCredential?> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    if (email == 'test@promododo.com' && password == 'password123') {
      return await _mockFirebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    }
    throw FirebaseAuthException(
      code: 'user-not-found',
      message: 'No user found for that email.',
    );
  }

  @override
  Future<UserCredential?> createUserWithEmailAndPassword({
    required String email,
    required String password,
    required String displayName,
  }) async {
    return await _mockFirebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  @override
  Future<UserCredential?> signInWithGoogle() async {
    return await _mockFirebaseAuth.signInWithCredential(
      GoogleAuthProvider.credential(),
    );
  }

  @override
  Future<void> signOut() async {
    await _mockFirebaseAuth.signOut();
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    if (email.isEmpty || !email.contains('@')) {
      throw FirebaseAuthException(
        code: 'invalid-email',
        message: 'The email address is not valid.',
      );
    }
    // Simulate successful password reset
  }

  @override
  Future<UserProfile?> getUserProfile(String userId) async {
    if (userId == 'test_user_123') {
      return UserProfile(
        id: userId,
        email: 'test@promododo.com',
        displayName: 'Test User',
        interests: [InterestCategory.clothingMens, InterestCategory.electronicsTech],
        gender: Gender.male,
        city: 'Cape Town',
        locationEnabled: true,
        notificationSettings: const NotificationSettings(),
        privacySettings: const PrivacySettings(),
        createdAt: DateTime.now().subtract(const Duration(days: 30)),
        updatedAt: DateTime.now(),
      );
    }
    return null;
  }

  @override
  Future<void> updateUserProfileInFirestore(UserProfile profile) async {
    // Simulate successful update
  }

  @override
  Future<void> deleteAccount() async {
    await _mockFirebaseAuth.currentUser?.delete();
  }

  @override
  Future<void> updateUserProfile({String? displayName, String? photoURL}) async {
    // Simulate successful profile update
  }

  @override
  Future<void> verifyPhoneNumber({
    required String phoneNumber,
    required Function(PhoneAuthCredential) verificationCompleted,
    required Function(FirebaseAuthException) verificationFailed,
    required Function(String, int?) codeSent,
    required Function(String) codeAutoRetrievalTimeout,
  }) async {
    if (phoneNumber.startsWith('+27')) {
      codeSent('test_verification_id', null);
    } else {
      verificationFailed(FirebaseAuthException(
        code: 'invalid-phone-number',
        message: 'Invalid phone number format.',
      ));
    }
  }

  @override
  Future<UserCredential?> signInWithPhoneCredential(
      PhoneAuthCredential credential) async {
    return await _mockFirebaseAuth.signInWithCredential(credential);
  }
}