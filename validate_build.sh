#!/bin/bash

# Promo Dodo Build Validation Script
# This script checks if the project is ready to build

set -e

echo "=========================================="
echo "Promo Dodo Build Validation"
echo "=========================================="
echo ""

# Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Counters
PASS=0
FAIL=0
WARN=0

check_pass() {
    echo -e "${GREEN}✓${NC} $1"
    PASS=$((PASS + 1))
}

check_fail() {
    echo -e "${RED}✗${NC} $1"
    FAIL=$((FAIL + 1))
}

check_warn() {
    echo -e "${YELLOW}⚠${NC} $1"
    WARN=$((WARN + 1))
}

echo "1. Checking Flutter installation..."
if command -v flutter &> /dev/null; then
    FLUTTER_VERSION=$(flutter --version | head -n 1)
    check_pass "Flutter is installed: $FLUTTER_VERSION"
else
    check_fail "Flutter is not installed"
    echo "   Install from: https://docs.flutter.dev/get-started/install"
fi
echo ""

echo "2. Checking project files..."

# Check essential files
if [ -f "pubspec.yaml" ]; then
    check_pass "pubspec.yaml exists"
else
    check_fail "pubspec.yaml not found"
fi

if [ -f "lib/main.dart" ]; then
    check_pass "lib/main.dart exists"
else
    check_fail "lib/main.dart not found"
fi

if [ -f "lib/config/firebase_config.dart" ]; then
    check_pass "Firebase config exists"
else
    check_fail "Firebase config not found"
fi

if [ -f "web/index.html" ]; then
    check_pass "web/index.html exists"
else
    check_fail "web/index.html not found"
fi

if [ -f "web/manifest.json" ]; then
    check_pass "web/manifest.json exists"
else
    check_fail "web/manifest.json not found"
fi

echo ""

echo "3. Checking web configuration..."

# Check if Firebase SDK scripts are in index.html
if grep -q "firebase-app-compat.js" web/index.html; then
    check_pass "Firebase SDK scripts included in index.html"
else
    check_warn "Firebase SDK scripts may be missing from index.html"
fi

# Check if kIsWeb is used in main.dart
if grep -q "kIsWeb" lib/main.dart; then
    check_pass "Browser compatibility checks present (kIsWeb)"
else
    check_warn "Browser compatibility checks may be missing"
fi

echo ""

echo "4. Checking critical files for navigation fix..."

if grep -q "pushAndRemoveUntil" lib/screens/onboarding/interests_selection_screen.dart; then
    check_pass "Navigation fix present in interests_selection_screen.dart"
else
    check_warn "Navigation fix may not be applied"
fi

if grep -q "getUserProfile" lib/providers/user_profile_provider.dart; then
    check_pass "Profile loading logic present in user_profile_provider.dart"
else
    check_warn "Profile loading logic may be missing"
fi

echo ""

echo "5. Checking dependency lock file..."

if [ -f "pubspec.lock" ]; then
    check_pass "pubspec.lock exists (dependencies have been fetched)"
else
    check_warn "pubspec.lock not found. Run 'flutter pub get'"
fi

echo ""

echo "6. Checking for common issues..."

# Check for very_good_analysis which might be strict
if grep -q "very_good_analysis" pubspec.yaml; then
    check_warn "very_good_analysis is enabled (strict linting)"
    echo "   This may cause build warnings. Consider disabling for initial testing."
fi

# Check if build folder exists (previous builds)
if [ -d "build/web" ]; then
    check_warn "Previous build detected in build/web"
    echo "   Consider running 'flutter clean' for a fresh build"
fi

echo ""
echo "=========================================="
echo "Validation Summary"
echo "=========================================="
echo -e "${GREEN}Passed:${NC} $PASS"
echo -e "${YELLOW}Warnings:${NC} $WARN"
echo -e "${RED}Failed:${NC} $FAIL"
echo ""

if [ $FAIL -eq 0 ]; then
    echo -e "${GREEN}✓ Project appears ready to build!${NC}"
    echo ""
    echo "Next steps:"
    echo "  1. Run: flutter pub get"
    echo "  2. Run: flutter build web"
    echo "  3. Or:  flutter run -d chrome"
    echo ""
    echo "See BUILD_TEST_INSTRUCTIONS.md for detailed instructions."
    exit 0
else
    echo -e "${RED}✗ Project has issues that need to be resolved${NC}"
    echo ""
    echo "Please fix the failed checks above before building."
    exit 1
fi
