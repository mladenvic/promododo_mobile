#!/bin/bash

# Promo Dodo Test Runner Script
echo "🧪 Running Promo Dodo Tests..."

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

print_section() {
    echo ""
    echo -e "${BLUE}========================================${NC}"
    echo -e "${BLUE}$1${NC}"
    echo -e "${BLUE}========================================${NC}"
}

# Test configuration
RUN_UNIT_TESTS=true
RUN_WIDGET_TESTS=true
RUN_INTEGRATION_TESTS=false
RUN_COVERAGE=true
COVERAGE_THRESHOLD=80

# Parse command line arguments
while [[ $# -gt 0 ]]; do
    case $1 in
        --unit-only)
            RUN_WIDGET_TESTS=false
            RUN_INTEGRATION_TESTS=false
            shift
            ;;
        --widget-only)
            RUN_UNIT_TESTS=false
            RUN_INTEGRATION_TESTS=false
            shift
            ;;
        --integration)
            RUN_INTEGRATION_TESTS=true
            shift
            ;;
        --no-coverage)
            RUN_COVERAGE=false
            shift
            ;;
        --coverage-threshold)
            COVERAGE_THRESHOLD="$2"
            shift 2
            ;;
        --help)
            echo "Usage: $0 [OPTIONS]"
            echo ""
            echo "Options:"
            echo "  --unit-only              Run only unit tests"
            echo "  --widget-only            Run only widget tests"
            echo "  --integration            Include integration tests"
            echo "  --no-coverage            Skip coverage analysis"
            echo "  --coverage-threshold N   Set coverage threshold (default: 80)"
            echo "  --help                   Show this help message"
            exit 0
            ;;
        *)
            print_error "Unknown option: $1"
            echo "Use --help for usage information"
            exit 1
            ;;
    esac
done

# Check if Flutter is available
check_flutter() {
    if ! command -v flutter &> /dev/null; then
        print_error "Flutter not found. Please install Flutter first."
        exit 1
    fi
}

# Generate code if needed
generate_code() {
    print_info "Checking if code generation is needed..."
    if [ ! -f "lib/models/user_profile.g.dart" ]; then
        print_info "Generating code files..."
        flutter packages pub run build_runner build --delete-conflicting-outputs
        if [ $? -ne 0 ]; then
            print_error "Code generation failed"
            exit 1
        fi
        print_success "Code generation completed"
    else
        print_success "Code files are up to date"
    fi
}

# Run static analysis
run_analysis() {
    print_section "Static Analysis"
    print_info "Running Flutter analyze..."

    flutter analyze
    if [ $? -eq 0 ]; then
        print_success "Static analysis passed"
        return 0
    else
        print_error "Static analysis failed"
        return 1
    fi
}

# Run unit tests
run_unit_tests() {
    print_section "Unit Tests"
    print_info "Running unit tests..."

    local test_args=""
    if [ "$RUN_COVERAGE" = true ]; then
        test_args="--coverage"
    fi

    flutter test test/unit/ $test_args
    local exit_code=$?

    if [ $exit_code -eq 0 ]; then
        print_success "Unit tests passed"
        return 0
    else
        print_error "Unit tests failed"
        return 1
    fi
}

# Run widget tests
run_widget_tests() {
    print_section "Widget Tests"
    print_info "Running widget tests..."

    flutter test test/widget/
    local exit_code=$?

    if [ $exit_code -eq 0 ]; then
        print_success "Widget tests passed"
        return 0
    else
        print_error "Widget tests failed"
        return 1
    fi
}

# Run integration tests
run_integration_tests() {
    print_section "Integration Tests"
    print_info "Running integration tests..."

    # Check if device/simulator is available
    local devices=$(flutter devices --machine | jq length)
    if [ "$devices" -eq 0 ]; then
        print_warning "No devices available for integration tests"
        print_info "Please start an emulator or connect a device"
        return 1
    fi

    flutter test integration_test/
    local exit_code=$?

    if [ $exit_code -eq 0 ]; then
        print_success "Integration tests passed"
        return 0
    else
        print_error "Integration tests failed"
        return 1
    fi
}

# Generate and analyze coverage
analyze_coverage() {
    if [ "$RUN_COVERAGE" = false ]; then
        return 0
    fi

    print_section "Coverage Analysis"

    if [ ! -f "coverage/lcov.info" ]; then
        print_warning "Coverage file not found. Running tests with coverage..."
        flutter test --coverage
    fi

    # Install lcov if not available (on macOS/Linux)
    if command -v lcov &> /dev/null; then
        print_info "Generating coverage report..."

        # Generate HTML coverage report
        genhtml coverage/lcov.info -o coverage/html

        # Calculate coverage percentage
        local coverage_summary=$(lcov --summary coverage/lcov.info 2>&1)
        local coverage_percent=$(echo "$coverage_summary" | grep -o 'lines......: [0-9.]*%' | grep -o '[0-9.]*' | head -1)

        print_info "Coverage: ${coverage_percent}%"

        # Check coverage threshold
        if (( $(echo "$coverage_percent >= $COVERAGE_THRESHOLD" | bc -l) )); then
            print_success "Coverage meets threshold (${COVERAGE_THRESHOLD}%)"
        else
            print_error "Coverage below threshold: ${coverage_percent}% < ${COVERAGE_THRESHOLD}%"
            return 1
        fi

        print_info "Coverage report generated: coverage/html/index.html"
    else
        print_warning "lcov not available. Install with: brew install lcov (macOS) or apt-get install lcov (Ubuntu)"
    fi

    return 0
}

# Check code formatting
check_formatting() {
    print_section "Code Formatting"
    print_info "Checking code formatting..."

    dart format --output=none --set-exit-if-changed .
    if [ $? -eq 0 ]; then
        print_success "Code is properly formatted"
        return 0
    else
        print_error "Code formatting issues found. Run 'dart format .' to fix."
        return 1
    fi
}

# Generate test report
generate_test_report() {
    print_section "Test Report"

    local total_tests=0
    local passed_tests=0
    local failed_tests=0

    # This is a simplified report - in a real scenario, you'd parse test output
    print_info "Test Summary:"

    if [ "$RUN_UNIT_TESTS" = true ]; then
        echo "  📋 Unit Tests: Completed"
    fi

    if [ "$RUN_WIDGET_TESTS" = true ]; then
        echo "  🎨 Widget Tests: Completed"
    fi

    if [ "$RUN_INTEGRATION_TESTS" = true ]; then
        echo "  🔗 Integration Tests: Completed"
    fi

    if [ "$RUN_COVERAGE" = true ] && [ -f "coverage/lcov.info" ]; then
        echo "  📊 Coverage Report: Generated"
    fi
}

# Main test runner
main() {
    echo "🎯 Promo Dodo Test Suite"
    echo "========================"
    echo "Configuration:"
    echo "  Unit Tests: $RUN_UNIT_TESTS"
    echo "  Widget Tests: $RUN_WIDGET_TESTS"
    echo "  Integration Tests: $RUN_INTEGRATION_TESTS"
    echo "  Coverage: $RUN_COVERAGE"
    echo "  Coverage Threshold: ${COVERAGE_THRESHOLD}%"
    echo ""

    # Prerequisites
    check_flutter
    generate_code

    local overall_result=0

    # Run static analysis
    if ! run_analysis; then
        overall_result=1
    fi

    # Run formatting check
    if ! check_formatting; then
        overall_result=1
    fi

    # Run tests
    if [ "$RUN_UNIT_TESTS" = true ]; then
        if ! run_unit_tests; then
            overall_result=1
        fi
    fi

    if [ "$RUN_WIDGET_TESTS" = true ]; then
        if ! run_widget_tests; then
            overall_result=1
        fi
    fi

    if [ "$RUN_INTEGRATION_TESTS" = true ]; then
        if ! run_integration_tests; then
            overall_result=1
        fi
    fi

    # Analyze coverage
    if ! analyze_coverage; then
        overall_result=1
    fi

    # Generate report
    generate_test_report

    echo ""
    echo "========================================="
    if [ $overall_result -eq 0 ]; then
        print_success "All tests passed! 🎉"
        echo ""
        echo "Next steps:"
        echo "  • Review coverage report: coverage/html/index.html"
        echo "  • Commit your changes"
        echo "  • Create a pull request"
    else
        print_error "Some tests failed! 😞"
        echo ""
        echo "Please fix the failing tests before committing."
    fi
    echo "========================================="

    exit $overall_result
}

# Trap to ensure cleanup
trap 'echo "Test run interrupted"' INT TERM

# Run main function
main "$@"