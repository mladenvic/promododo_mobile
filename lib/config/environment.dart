enum Environment {
  development,
  staging,
  production,
}

class EnvironmentConfig {
  static const Environment _currentEnvironment = Environment.development;

  static Environment get current => _currentEnvironment;

  static bool get isDevelopment => _currentEnvironment == Environment.development;
  static bool get isStaging => _currentEnvironment == Environment.staging;
  static bool get isProduction => _currentEnvironment == Environment.production;

  // API Configuration
  static String get baseApiUrl {
    switch (_currentEnvironment) {
      case Environment.development:
        return 'https://dev-api.promododo.com/v1';
      case Environment.staging:
        return 'https://staging-api.promododo.com/v1';
      case Environment.production:
        return 'https://api.promododo.com/v1';
    }
  }

  // Firebase Configuration
  static String get firebaseProjectId {
    switch (_currentEnvironment) {
      case Environment.development:
        return 'promododo-8f5dc-dev';
      case Environment.staging:
        return 'promododo-8f5dc-staging';
      case Environment.production:
        return 'promododo-8f5dc';
    }
  }

  // AdMob Configuration
  static String get adMobAppId {
    switch (_currentEnvironment) {
      case Environment.development:
        return 'ca-app-pub-3940256099942544~3347511713'; // Test ads
      case Environment.staging:
        return 'ca-app-pub-3940256099942544~3347511713'; // Test ads
      case Environment.production:
        return 'ca-app-pub-YOUR-ACTUAL-APP-ID~YOUR-APP-ID'; // Real ads
    }
  }

  static String get adMobBannerId {
    switch (_currentEnvironment) {
      case Environment.development:
        return 'ca-app-pub-3940256099942544/6300978111'; // Test banner
      case Environment.staging:
        return 'ca-app-pub-3940256099942544/6300978111'; // Test banner
      case Environment.production:
        return 'ca-app-pub-YOUR-ACTUAL-APP-ID/YOUR-BANNER-ID'; // Real banner
    }
  }

  // Logging Configuration
  static bool get enableLogging => !isProduction;
  static bool get enableCrashlytics => isStaging || isProduction;
  static bool get enableAnalytics => isStaging || isProduction;

  // Development Features
  static bool get enableDebugMenu => isDevelopment;
  static bool get enableNetworkInspector => isDevelopment;
  static bool get enablePerformanceMonitoring => isDevelopment || isStaging;

  // Cache Configuration
  static Duration get cacheExpiration {
    switch (_currentEnvironment) {
      case Environment.development:
        return const Duration(minutes: 5); // Short cache for development
      case Environment.staging:
        return const Duration(minutes: 30);
      case Environment.production:
        return const Duration(hours: 1);
    }
  }

  // Network Configuration
  static Duration get networkTimeout {
    switch (_currentEnvironment) {
      case Environment.development:
        return const Duration(seconds: 60); // Longer timeout for debugging
      case Environment.staging:
        return const Duration(seconds: 30);
      case Environment.production:
        return const Duration(seconds: 15);
    }
  }

  // Feature Flags
  static bool get enableNewCampaignUI => isDevelopment || isStaging;
  static bool get enableAdvancedSearch => isDevelopment;
  static bool get enablePushNotifications => true;
  static bool get enableLocationServices => true;
  static bool get enableSocialSharing => isStaging || isProduction;

  // Test Configuration
  static bool get enableTestData => isDevelopment;
  static bool get enableMockServices => isDevelopment;
  static bool get enableE2ETesting => isDevelopment || isStaging;

  // Security Configuration
  static bool get enableSSLPinning => isProduction;
  static bool get enableJailbreakDetection => isProduction;
  static bool get enableDebugProtection => isProduction;

  // Performance Configuration
  static int get maxConcurrentRequests {
    switch (_currentEnvironment) {
      case Environment.development:
        return 3;
      case Environment.staging:
        return 5;
      case Environment.production:
        return 10;
    }
  }

  // UI Configuration
  static bool get showPerformanceOverlay => isDevelopment;
  static bool get enableGridDebugInformation => isDevelopment;
  static bool get enableSemanticsDebugger => isDevelopment;

  // Data Seeding Configuration
  static bool get autoSeedData => isDevelopment;
  static String get defaultTestScenario => 'default';

  // South African Specific Configuration
  static String get defaultCountry => 'South Africa';
  static String get defaultCurrency => 'ZAR';
  static String get defaultTimezone => 'Africa/Johannesburg';
  static List<String> get supportedCities => [
        'Cape Town',
        'Johannesburg',
        'Durban',
        'Pretoria',
        'Port Elizabeth',
        'Bloemfontein',
      ];

  // Notification Configuration
  static bool get enableBackgroundNotifications => true;
  static Duration get notificationBatchInterval {
    switch (_currentEnvironment) {
      case Environment.development:
        return const Duration(seconds: 30);
      case Environment.staging:
        return const Duration(minutes: 5);
      case Environment.production:
        return const Duration(minutes: 15);
    }
  }

  // Error Reporting Configuration
  static bool get enableErrorReporting => isStaging || isProduction;
  static bool get enableUserFeedback => true;
  static String get supportEmail => 'support@promododo.com';

  // Analytics Configuration
  static bool get enableUserTracking => isStaging || isProduction;
  static bool get enablePerformanceTracking => true;
  static bool get enableCrashReporting => isStaging || isProduction;

  // Development Utilities
  static Map<String, dynamic> get developmentConfig => {
        'environment': _currentEnvironment.toString(),
        'baseApiUrl': baseApiUrl,
        'firebaseProjectId': firebaseProjectId,
        'enableLogging': enableLogging,
        'enableDebugMenu': enableDebugMenu,
        'cacheExpiration': cacheExpiration.toString(),
        'networkTimeout': networkTimeout.toString(),
        'autoSeedData': autoSeedData,
        'maxConcurrentRequests': maxConcurrentRequests,
      };

  // Validation
  static void validateConfiguration() {
    assert(baseApiUrl.isNotEmpty, 'Base API URL cannot be empty');
    assert(firebaseProjectId.isNotEmpty, 'Firebase Project ID cannot be empty');
    assert(supportedCities.isNotEmpty, 'Supported cities list cannot be empty');
    assert(defaultCountry.isNotEmpty, 'Default country cannot be empty');

    if (isProduction) {
      assert(!enableDebugMenu, 'Debug menu should be disabled in production');
      assert(!enableTestData, 'Test data should be disabled in production');
      assert(enableSSLPinning, 'SSL pinning should be enabled in production');
    }
  }
}