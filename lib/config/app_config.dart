import 'package:flutter/material.dart';

class AppConfig {
  static const String appName = 'Promo Dodo';
  static const String version = '1.0.0';

  // Colors
  static const Color primaryColor = Color(0xFF6B46C1);
  static const Color secondaryColor = Color(0xFFEC4899);
  static const Color accentColor = Color(0xFFF59E0B);
  static const Color backgroundColor = Color(0xFFF8FAFC);
  static const Color surfaceColor = Color(0xFFFFFFFF);
  static const Color errorColor = Color(0xFFEF4444);
  static const Color successColor = Color(0xFF10B981);
  static const Color warningColor = Color(0xFFF59E0B);

  // Text Colors
  static const Color textPrimary = Color(0xFF1F2937);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textLight = Color(0xFF9CA3AF);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryColor, secondaryColor],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient urgencyGradient = LinearGradient(
    colors: [errorColor, warningColor],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Spacing
  static const double paddingXS = 4.0;
  static const double paddingSM = 8.0;
  static const double paddingMD = 16.0;
  static const double paddingLG = 24.0;
  static const double paddingXL = 32.0;

  // Border Radius
  static const double radiusSM = 8.0;
  static const double radiusMD = 12.0;
  static const double radiusLG = 16.0;
  static const double radiusXL = 24.0;

  // Font Sizes
  static const double fontSizeXS = 12.0;
  static const double fontSizeSM = 14.0;
  static const double fontSizeMD = 16.0;
  static const double fontSizeLG = 18.0;
  static const double fontSizeXL = 20.0;
  static const double fontSizeXXL = 24.0;
  static const double fontSizeTitle = 28.0;
  static const double fontSizeHeader = 32.0;

  // Breakpoints
  static const double mobileBreakpoint = 768.0;
  static const double tabletBreakpoint = 1024.0;

  // Animation Durations
  static const Duration animationFast = Duration(milliseconds: 150);
  static const Duration animationNormal = Duration(milliseconds: 300);
  static const Duration animationSlow = Duration(milliseconds: 500);

  // AdMob Configuration
  static const String adMobAndroidAppId = 'ca-app-pub-3940256099942544~3347511713';
  static const String adMobIOSAppId = 'ca-app-pub-3940256099942544~1458002511';
  static const String adMobBannerAndroidId = 'ca-app-pub-3940256099942544/6300978111';
  static const String adMobBannerIOSId = 'ca-app-pub-3940256099942544/2934735716';
  static const String adMobInterstitialAndroidId = 'ca-app-pub-3940256099942544/1033173712';
  static const String adMobInterstitialIOSId = 'ca-app-pub-3940256099942544/4411468910';

  // API Configuration
  static const String baseApiUrl = 'https://api.promododo.com/v1';
  static const Duration apiTimeout = Duration(seconds: 30);

  // Cache Configuration
  static const Duration cacheExpiration = Duration(hours: 1);
  static const int maxCacheSize = 100; // MB

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 50;

  // South African Retailers
  static const List<String> southAfricanRetailers = [
    'Takealot',
    'Superbalist',
    'Shoprite',
    'Checkers',
    'Pick n Pay',
    'Woolworths',
    'Makro',
    'Game',
    'Dis-Chem',
    'Clicks',
  ];

  // Affiliate Networks
  static const List<String> affiliateNetworks = [
    'Awin',
    'CJ Affiliate',
    'Rakuten',
    'Amazon Associates',
    'ShareASale',
    'Impact',
  ];
}