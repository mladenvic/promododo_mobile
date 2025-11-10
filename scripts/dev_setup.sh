#!/bin/bash

# Promo Dodo Development Setup Script
echo "🚀 Setting up Promo Dodo development environment..."

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Functions
print_success() {
    echo -e "${GREEN}✅ $1${NC}"
}

print_error() {
    echo -e "${RED}❌ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

print_info() {
    echo -e "${BLUE}ℹ️  $1${NC}"
}

# Check if Flutter is installed
check_flutter() {
    print_info "Checking Flutter installation..."
    if command -v flutter &> /dev/null; then
        FLUTTER_VERSION=$(flutter --version | head -n 1)
        print_success "Flutter found: $FLUTTER_VERSION"
        return 0
    else
        print_error "Flutter not found. Please install Flutter first."
        print_info "Visit: https://flutter.dev/docs/get-started/install"
        return 1
    fi
}

# Check if Dart is installed
check_dart() {
    print_info "Checking Dart installation..."
    if command -v dart &> /dev/null; then
        DART_VERSION=$(dart --version)
        print_success "Dart found: $DART_VERSION"
        return 0
    else
        print_error "Dart not found. This usually comes with Flutter."
        return 1
    fi
}

# Check if Firebase CLI is installed
check_firebase_cli() {
    print_info "Checking Firebase CLI..."
    if command -v firebase &> /dev/null; then
        FIREBASE_VERSION=$(firebase --version)
        print_success "Firebase CLI found: $FIREBASE_VERSION"
        return 0
    else
        print_warning "Firebase CLI not found. Installing..."
        npm install -g firebase-tools
        if [ $? -eq 0 ]; then
            print_success "Firebase CLI installed successfully"
            return 0
        else
            print_error "Failed to install Firebase CLI"
            return 1
        fi
    fi
}

# Install Flutter dependencies
install_dependencies() {
    print_info "Installing Flutter dependencies..."
    flutter pub get
    if [ $? -eq 0 ]; then
        print_success "Dependencies installed successfully"
        return 0
    else
        print_error "Failed to install dependencies"
        return 1
    fi
}

# Generate code
generate_code() {
    print_info "Generating code files..."
    flutter packages pub run build_runner build --delete-conflicting-outputs
    if [ $? -eq 0 ]; then
        print_success "Code generation completed"
        return 0
    else
        print_error "Code generation failed"
        return 1
    fi
}

# Setup Firebase
setup_firebase() {
    print_info "Setting up Firebase..."

    # Check if firebase project is configured
    if [ -f "firebase.json" ]; then
        print_success "Firebase configuration found"
    else
        print_warning "Firebase not configured. Initializing..."
        firebase init
    fi

    # Login to Firebase (if not already logged in)
    firebase login --no-localhost

    print_success "Firebase setup completed"
}

# Setup Android development
setup_android() {
    print_info "Checking Android setup..."

    # Check if Android SDK is available
    if [ -d "$ANDROID_HOME" ]; then
        print_success "Android SDK found at: $ANDROID_HOME"
    else
        print_warning "ANDROID_HOME not set. Please configure Android SDK."
    fi

    # Check if android tools are available
    if command -v adb &> /dev/null; then
        print_success "Android Debug Bridge (adb) found"
    else
        print_warning "ADB not found in PATH"
    fi
}

# Setup iOS development (macOS only)
setup_ios() {
    if [[ "$OSTYPE" == "darwin"* ]]; then
        print_info "Checking iOS setup..."

        # Check if Xcode is installed
        if command -v xcodebuild &> /dev/null; then
            XCODE_VERSION=$(xcodebuild -version | head -n 1)
            print_success "Xcode found: $XCODE_VERSION"
        else
            print_warning "Xcode not found. Install from App Store for iOS development."
        fi

        # Check if CocoaPods is installed
        if command -v pod &> /dev/null; then
            POD_VERSION=$(pod --version)
            print_success "CocoaPods found: $POD_VERSION"
        else
            print_warning "CocoaPods not found. Installing..."
            sudo gem install cocoapods
        fi

        # Install iOS pods
        if [ -d "ios" ]; then
            print_info "Installing iOS pods..."
            cd ios && pod install && cd ..
            print_success "iOS pods installed"
        fi
    else
        print_info "Skipping iOS setup (not on macOS)"
    fi
}

# Run Flutter doctor
run_flutter_doctor() {
    print_info "Running Flutter doctor..."
    flutter doctor -v
}

# Setup git hooks
setup_git_hooks() {
    print_info "Setting up Git hooks..."

    mkdir -p .git/hooks

    # Pre-commit hook
    cat > .git/hooks/pre-commit << 'EOF'
#!/bin/sh
echo "Running pre-commit checks..."

# Check formatting
if ! dart format --output=none --set-exit-if-changed .; then
    echo "❌ Code is not properly formatted. Run 'dart format .' to fix."
    exit 1
fi

# Run analyzer
if ! flutter analyze; then
    echo "❌ Flutter analyze failed. Please fix the issues."
    exit 1
fi

# Run tests
if ! flutter test --no-sound-null-safety; then
    echo "❌ Tests failed. Please fix failing tests."
    exit 1
fi

echo "✅ Pre-commit checks passed"
EOF

    chmod +x .git/hooks/pre-commit
    print_success "Git hooks configured"
}

# Create development configuration
create_dev_config() {
    print_info "Creating development configuration..."

    # Create local development configuration file
    cat > .env.development << 'EOF'
# Development Environment Configuration
ENVIRONMENT=development
DEBUG_MODE=true
ENABLE_LOGGING=true
ENABLE_MOCK_DATA=true
API_BASE_URL=https://dev-api.promododo.com/v1
FIREBASE_PROJECT_ID=promododo-8f5dc-dev
EOF

    print_success "Development configuration created"
}

# Setup test data
setup_test_data() {
    print_info "Setting up test data..."

    # This would connect to Firebase and seed test data
    # For now, we'll just create a reminder
    echo "Remember to run the data seeder from the debug menu once the app is running"
    print_success "Test data setup instructions created"
}

# Main setup function
main() {
    echo "🎯 Promo Dodo Development Setup"
    echo "================================"

    # Check prerequisites
    check_flutter || exit 1
    check_dart || exit 1

    # Install dependencies
    install_dependencies || exit 1

    # Generate code
    generate_code || exit 1

    # Setup tools
    check_firebase_cli
    setup_android
    setup_ios

    # Setup development environment
    setup_git_hooks
    create_dev_config
    setup_test_data

    # Run doctor to check everything
    run_flutter_doctor

    echo ""
    echo "🎉 Development setup completed!"
    echo ""
    echo "Next steps:"
    echo "1. Configure Firebase project settings"
    echo "2. Add google-services.json for Android"
    echo "3. Add GoogleService-Info.plist for iOS"
    echo "4. Run 'flutter run' to start development"
    echo ""
    echo "Useful commands:"
    echo "  flutter run                  - Start the app"
    echo "  flutter test                 - Run tests"
    echo "  flutter analyze              - Run static analysis"
    echo "  dart format .                - Format code"
    echo "  flutter clean                - Clean build files"
    echo ""
    print_success "Setup complete! Happy coding! 🚀"
}

# Run main function
main "$@"