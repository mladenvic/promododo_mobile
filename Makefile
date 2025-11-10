# Promo Dodo Mobile App Makefile
# Provides convenient commands for development and testing

.PHONY: help setup clean deps test build run format analyze coverage install-android install-ios

# Default target
help: ## Show this help message
	@echo "Promo Dodo Mobile Development Commands"
	@echo "======================================"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

# Setup and Installation
setup: ## Initial project setup
	@echo "🚀 Setting up Promo Dodo development environment..."
	@chmod +x scripts/dev_setup.sh
	@./scripts/dev_setup.sh

deps: ## Install dependencies
	@echo "📦 Installing dependencies..."
	@flutter pub get

clean: ## Clean build files and dependencies
	@echo "🧹 Cleaning project..."
	@flutter clean
	@flutter pub get

generate: ## Generate code files
	@echo "⚙️  Generating code..."
	@flutter packages pub run build_runner build --delete-conflicting-outputs

# Development
run: ## Run the app in debug mode
	@echo "🚀 Starting Promo Dodo..."
	@flutter run

run-web: ## Run the app in web browser
	@echo "🌐 Starting Promo Dodo in browser..."
	@flutter run -d chrome

run-web-debug: ## Run web with debug tools
	@echo "🌐 Starting Promo Dodo in browser (Debug)..."
	@flutter run -d chrome --web-renderer html --dart-define=FLUTTER_WEB_USE_SKIA=false

run-web-server: ## Run web on local server
	@echo "🌐 Starting Promo Dodo web server..."
	@flutter run -d web-server --web-port 8080

run-release: ## Run the app in release mode
	@echo "🚀 Starting Promo Dodo (Release)..."
	@flutter run --release

run-profile: ## Run the app in profile mode
	@echo "🚀 Starting Promo Dodo (Profile)..."
	@flutter run --profile

hot-reload: ## Enable hot reload (run this in another terminal)
	@echo "🔥 Hot reload enabled. Press 'r' in the main terminal to reload."

# Code Quality
format: ## Format code
	@echo "✨ Formatting code..."
	@dart format .

format-check: ## Check code formatting
	@echo "🔍 Checking code formatting..."
	@dart format --output=none --set-exit-if-changed .

analyze: ## Run static analysis
	@echo "🔍 Running static analysis..."
	@flutter analyze

lint: ## Run linting
	@echo "🔍 Running linter..."
	@flutter analyze --fatal-infos

# Testing
test: ## Run all tests
	@echo "🧪 Running all tests..."
	@chmod +x scripts/run_tests.sh
	@./scripts/run_tests.sh

test-unit: ## Run unit tests only
	@echo "🧪 Running unit tests..."
	@./scripts/run_tests.sh --unit-only

test-widget: ## Run widget tests only
	@echo "🧪 Running widget tests..."
	@./scripts/run_tests.sh --widget-only

test-integration: ## Run integration tests
	@echo "🧪 Running integration tests..."
	@./scripts/run_tests.sh --integration

test-coverage: ## Run tests with coverage
	@echo "🧪 Running tests with coverage..."
	@flutter test --coverage

coverage: ## Generate coverage report
	@echo "📊 Generating coverage report..."
	@flutter test --coverage
	@genhtml coverage/lcov.info -o coverage/html
	@echo "Coverage report: coverage/html/index.html"

# Building
build-web: ## Build web app
	@echo "🌐 Building web app..."
	@flutter build web

build-web-release: ## Build web app for production
	@echo "🌐 Building web app (Release)..."
	@flutter build web --release --web-renderer canvaskit

build-web-html: ## Build web app with HTML renderer
	@echo "🌐 Building web app (HTML renderer)..."
	@flutter build web --web-renderer html

build-android: ## Build Android APK
	@echo "🔨 Building Android APK..."
	@flutter build apk

build-android-release: ## Build Android release APK
	@echo "🔨 Building Android release APK..."
	@flutter build apk --release

build-android-bundle: ## Build Android App Bundle
	@echo "🔨 Building Android App Bundle..."
	@flutter build appbundle

build-ios: ## Build iOS app
	@echo "🔨 Building iOS app..."
	@flutter build ios

build-ios-release: ## Build iOS release
	@echo "🔨 Building iOS release..."
	@flutter build ios --release

build-all: ## Build for all platforms
	@echo "🔨 Building for all platforms..."
	@make build-web-release
	@make build-android-release
	@make build-android-bundle
	@make build-ios-release

# Installation
install-android: ## Install on Android device
	@echo "📱 Installing on Android device..."
	@flutter install

install-ios: ## Install on iOS device
	@echo "📱 Installing on iOS device..."
	@flutter install

# Development Tools
doctor: ## Run Flutter doctor
	@echo "🩺 Running Flutter doctor..."
	@flutter doctor -v

devices: ## List available devices
	@echo "📱 Available devices:"
	@flutter devices

emulators: ## List available emulators
	@echo "🖥️  Available emulators:"
	@flutter emulators

launch-emulator: ## Launch Android emulator
	@echo "🚀 Launching Android emulator..."
	@flutter emulators --launch Pixel_7_Pro_API_34

# Firebase
firebase-login: ## Login to Firebase
	@echo "🔐 Logging into Firebase..."
	@firebase login

firebase-init: ## Initialize Firebase
	@echo "🔥 Initializing Firebase..."
	@firebase init

firebase-deploy: ## Deploy to Firebase
	@echo "🚀 Deploying to Firebase..."
	@firebase deploy

# Data Management
seed-data: ## Seed development data
	@echo "🌱 Seeding development data..."
	@echo "Use the debug menu in the app to seed data"

clear-data: ## Clear development data
	@echo "🧹 Clearing development data..."
	@echo "Use the debug menu in the app to clear data"

# Maintenance
upgrade: ## Upgrade Flutter and dependencies
	@echo "⬆️  Upgrading Flutter and dependencies..."
	@flutter upgrade
	@flutter pub upgrade

outdated: ## Check for outdated dependencies
	@echo "📦 Checking for outdated dependencies..."
	@flutter pub outdated

# Git Operations
git-hooks: ## Install Git hooks
	@echo "🪝 Installing Git hooks..."
	@chmod +x scripts/dev_setup.sh
	@./scripts/dev_setup.sh

pre-commit: ## Run pre-commit checks
	@echo "✅ Running pre-commit checks..."
	@make format-check
	@make analyze
	@make test-unit

# Documentation
docs: ## Generate documentation
	@echo "📚 Generating documentation..."
	@dart doc .

# Environment Management
env-dev: ## Switch to development environment
	@echo "🔄 Switching to development environment..."
	@cp .env.development .env

env-staging: ## Switch to staging environment
	@echo "🔄 Switching to staging environment..."
	@cp .env.staging .env

env-prod: ## Switch to production environment
	@echo "🔄 Switching to production environment..."
	@cp .env.production .env

# Performance
profile-build: ## Profile build performance
	@echo "📈 Profiling build performance..."
	@flutter build apk --analyze-size

bundle-analysis: ## Analyze bundle size
	@echo "📏 Analyzing bundle size..."
	@flutter build apk --target-platform android-arm64 --analyze-size

# Security
security-scan: ## Run security scan
	@echo "🔒 Running security scan..."
	@flutter pub audit

# Debugging
debug-info: ## Show debug information
	@echo "🐛 Debug Information:"
	@echo "Flutter Version: $$(flutter --version | head -n 1)"
	@echo "Dart Version: $$(dart --version)"
	@echo "Project: Promo Dodo Mobile"
	@echo "Environment: Development"

logs: ## Show app logs
	@echo "📋 Showing app logs..."
	@flutter logs

# Quick Commands
q-test: test-unit ## Quick unit test (alias)
q-build: build-android ## Quick build (alias)
q-run: run ## Quick run (alias)

# Release Management
tag: ## Create a git tag for release
	@echo "🏷️  Creating release tag..."
	@read -p "Enter version (e.g., v1.0.0): " version; \
	git tag -a $$version -m "Release $$version"; \
	git push origin $$version

release-notes: ## Generate release notes
	@echo "📝 Generating release notes..."
	@git log --oneline --decorate --graph --since="1 month ago"

# Maintenance Tasks
check-deps: ## Check dependency health
	@echo "🔍 Checking dependency health..."
	@flutter pub deps

check-licenses: ## Check dependency licenses
	@echo "📜 Checking licenses..."
	@flutter pub deps --style=list | grep -E '^[a-z]' | sort

# All-in-one commands
full-setup: setup deps generate ## Complete setup from scratch
full-test: format-check analyze test ## Run all quality checks
full-build: clean deps generate build-all ## Clean build for all platforms

# Development workflow
workflow: ## Typical development workflow
	@echo "🔄 Running development workflow..."
	@make format
	@make analyze
	@make test-unit
	@make build-android
	@echo "✅ Development workflow completed!"