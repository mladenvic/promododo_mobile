# Promo Dodo Mobile - Development & Testing Guide

## 🚀 Quick Start

### Prerequisites
- Flutter SDK 3.16.0+
- Dart SDK 3.0+
- Android Studio / VS Code
- Firebase CLI
- Git

### Setup Development Environment
```bash
# Clone the repository
git clone <repository-url>
cd promododo_mobile

# Run automated setup
make setup

# Or manually:
chmod +x scripts/dev_setup.sh
./scripts/dev_setup.sh
```

### Run the App
```bash
# Start development server
make run

# Or using Flutter directly
flutter run
```

## 🧪 Testing Framework

### Overview
Our testing strategy includes:
- **Unit Tests**: Test individual functions and classes
- **Widget Tests**: Test UI components in isolation
- **Integration Tests**: Test complete user flows
- **Mock Services**: Simulate Firebase and external APIs

### Test Structure
```
test/
├── unit/                   # Unit tests
│   ├── services/          # Service layer tests
│   ├── providers/         # State management tests
│   └── models/            # Data model tests
├── widget/                # Widget/UI tests
│   ├── screens/           # Screen widget tests
│   └── components/        # Component widget tests
├── integration/           # Integration tests
├── mocks/                 # Mock implementations
├── fixtures/              # Test data and fixtures
└── golden/                # Golden file tests
```

### Running Tests

#### All Tests
```bash
make test
# Or with script
./scripts/run_tests.sh
```

#### Specific Test Types
```bash
# Unit tests only
make test-unit

# Widget tests only
make test-widget

# Integration tests
make test-integration

# With coverage
make test-coverage
```

#### Test Options
```bash
# Custom test runs
./scripts/run_tests.sh --unit-only
./scripts/run_tests.sh --coverage-threshold 90
./scripts/run_tests.sh --integration --no-coverage
```

### Test Configuration

#### Coverage Requirements
- **Minimum Coverage**: 80%
- **Target Coverage**: 90%+
- **Critical Paths**: 95%+

#### Mock Services
- `MockAuthService`: Firebase Authentication simulation
- `MockFirestore`: Firestore database simulation
- `MockStorage`: File storage simulation
- Test data fixtures for consistent testing

### Writing Tests

#### Unit Test Example
```dart
// test/unit/services/auth_service_test.dart
import 'package:flutter_test/flutter_test.dart';
import '../../../lib/services/auth_service.dart';

void main() {
  group('AuthService Tests', () {
    late AuthService authService;

    setUp(() {
      authService = AuthService();
    });

    test('should sign in with valid credentials', () async {
      // Arrange
      const email = 'test@promododo.com';
      const password = 'password123';

      // Act
      final result = await authService.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Assert
      expect(result, isNotNull);
    });
  });
}
```

#### Widget Test Example
```dart
// test/widget/login_screen_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import '../../lib/screens/auth/login_screen.dart';

void main() {
  testWidgets('should display login form', (tester) async {
    // Arrange
    await tester.pumpWidget(
      MaterialApp(home: LoginScreen()),
    );

    // Assert
    expect(find.text('Sign In'), findsOneWidget);
    expect(find.byType(TextFormField), findsNWidgets(2));
  });
}
```

## 🛠️ Development Tools

### Debug Menu
Access the debug menu in development builds:
- **Data Seeding**: Add sample campaigns and users
- **Environment Info**: View current configuration
- **Logging**: View and export app logs
- **Performance**: Monitor app performance
- **Notifications**: Test push notifications

### Logging System
```dart
// Use throughout the app
Logger.info('User signed in', tag: 'AUTH');
Logger.error('API call failed', error: e, stackTrace: stackTrace);
Logger.performance('Campaign load', duration);
Logger.userAction('campaign_tap', screen: 'home', parameters: {'id': '123'});
```

### Environment Configuration
```dart
// lib/config/environment.dart
class EnvironmentConfig {
  static Environment get current => Environment.development;
  static bool get isDevelopment => current == Environment.development;
  static String get baseApiUrl => 'https://dev-api.promododo.com/v1';
}
```

## 🔄 Development Workflow

### Daily Development
```bash
# 1. Update dependencies
make deps

# 2. Generate code if needed
make generate

# 3. Run static analysis
make analyze

# 4. Format code
make format

# 5. Run tests
make test-unit

# 6. Run the app
make run
```

### Before Committing
```bash
# Run the full workflow
make workflow

# Or step by step:
make format-check
make analyze
make test
make build-android
```

### Git Hooks
Pre-commit hooks automatically run:
- Code formatting check
- Static analysis
- Unit tests

## 📱 Platform-Specific Development

### Android Development
```bash
# Build debug APK
make build-android

# Build release APK
make build-android-release

# Build App Bundle
make build-android-bundle

# Install on device
make install-android
```

### iOS Development (macOS only)
```bash
# Build iOS app
make build-ios

# Build release
make build-ios-release

# Install on device
make install-ios
```

## 🔥 Firebase Development

### Local Development
1. **Setup Firebase Project**:
   ```bash
   firebase login
   firebase init
   ```

2. **Configure Environment**:
   - Add `google-services.json` for Android
   - Add `GoogleService-Info.plist` for iOS

3. **Seed Development Data**:
   - Use debug menu to seed test data
   - Or run data seeder programmatically

### Firebase Services Used
- **Authentication**: Email, Google, Phone
- **Firestore**: Real-time database
- **Storage**: File and image storage
- **Cloud Messaging**: Push notifications
- **Analytics**: User behavior tracking

## 🚀 Continuous Integration

### GitHub Actions Pipeline
```yaml
# .github/workflows/ci.yml
- Static Analysis
- Unit Tests
- Widget Tests
- Integration Tests
- Build Android/iOS
- Security Scan
- Deploy to Staging/Production
```

### Quality Gates
- ✅ All tests pass
- ✅ Code coverage > 80%
- ✅ No static analysis issues
- ✅ Code properly formatted
- ✅ Build succeeds

## 🐛 Debugging

### Common Issues

#### Build Issues
```bash
# Clean and rebuild
make clean
flutter clean
flutter pub get
```

#### Test Issues
```bash
# Update golden files
flutter test --update-goldens

# Clear test cache
flutter test --clear-cache
```

#### Firebase Issues
```bash
# Re-authenticate
firebase login --reauth

# Check project configuration
firebase projects:list
```

### Debug Commands
```bash
# Show Flutter doctor
make doctor

# List devices
make devices

# Show debug info
make debug-info

# View logs
make logs
```

## 📊 Performance Monitoring

### Performance Tests
- Bundle size analysis
- Memory usage monitoring
- Network request optimization
- Frame rate monitoring

### Performance Commands
```bash
# Profile build performance
make profile-build

# Analyze bundle size
make bundle-analysis

# Memory profiling
flutter run --profile
```

## 🔒 Security

### Security Practices
- ✅ Input validation
- ✅ Secure storage
- ✅ Network security
- ✅ Authentication flows
- ✅ Permission handling

### Security Scanning
```bash
# Run security audit
make security-scan

# Check dependencies
make check-deps

# License compliance
make check-licenses
```

## 📝 Code Style

### Formatting
- Use `dart format` for consistent formatting
- Follow Flutter/Dart style guide
- Use meaningful variable names
- Add documentation for public APIs

### Linting Rules
- Enable `flutter_lints`
- Custom rules in `analysis_options.yaml`
- Strict type checking
- No unused imports/variables

## 🚢 Release Management

### Release Process
1. **Version Bump**: Update `pubspec.yaml`
2. **Changelog**: Update `CHANGELOG.md`
3. **Testing**: Full test suite
4. **Build**: Create release builds
5. **Deploy**: Upload to app stores

### Release Commands
```bash
# Create release tag
make tag

# Generate release notes
make release-notes

# Build all platforms
make build-all
```

## 📚 Additional Resources

### Documentation
- [Flutter Documentation](https://flutter.dev/docs)
- [Firebase Documentation](https://firebase.google.com/docs)
- [Dart Documentation](https://dart.dev/guides)

### Tools
- [Flutter Inspector](https://flutter.dev/docs/development/tools/inspector)
- [Firebase Console](https://console.firebase.google.com)
- [VS Code Extensions](https://flutter.dev/docs/get-started/editor)

### Testing Resources
- [Flutter Testing Guide](https://flutter.dev/docs/testing)
- [Widget Testing](https://flutter.dev/docs/cookbook/testing/widget)
- [Integration Testing](https://flutter.dev/docs/testing/integration-tests)

## ⚡ Quick Reference

### Essential Commands
```bash
make help           # Show all available commands
make setup          # Initial project setup
make run            # Start development server
make test           # Run all tests
make build-android  # Build Android APK
make workflow       # Full development workflow
```

### File Locations
- **Config**: `lib/config/`
- **Tests**: `test/`
- **Scripts**: `scripts/`
- **Documentation**: `docs/`
- **Firebase**: `firebase.json`

---

**Happy Coding! 🚀**

For questions or issues, check the documentation or reach out to the development team.