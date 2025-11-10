# Promo Dodo Mobile App

A Flutter-based mobile application that provides users with a curated feed of promotional products and services, similar to Zalando Lounge and Bash.com. The app focuses exclusively on flash sales, limited-time deals, and exclusive offers, creating a premium shopping experience with countdown timers and urgency-driven design.

## Features

### ✅ Implemented Core Features

#### 🔐 Firebase Authentication
- **Multiple Sign-in Methods**: Email/password, Google Sign-in, and phone number authentication
- **Complete User Management**: Registration, login, password reset, and account deletion
- **Secure Profile Management**: Firebase Firestore integration for user data

#### 👤 Comprehensive User Profile System
- **Gender Preferences**: Male, Female, Other, Prefer not to say
- **Location Services**: Optional city selection for localized deals
- **Extensive Interest Categories**:
  - Personal Care (Haircuts, Beauty Salons, Spas, Skincare)
  - Fitness (Gyms, Yoga, Pilates)
  - Fashion (Clothing, Shoes, Accessories by category and style)
  - Food & Dining (Restaurants, Cafés, Desserts by type)
  - Entertainment (Nightlife, Events, Gaming)
  - Shopping (Electronics, Grocery, Health, Books)
  - Services (Repairs, Car Wash, Tailoring)
  - Lifestyle (Home Decor, Pets, Family Activities)
  - Travel & Learning (Tourism, Education, Courses)
  - Financial (Banking, Subscriptions, Insurance)

#### 🔥 Flash Sale Feed with Advanced Features
- **Grid Layout**: Masonry grid for optimal visual presentation
- **Urgency Indicators**: Real-time countdown timers and availability tracking
- **Smart Categorization**:
  - Sponsored promotions (clearly labeled)
  - Featured deals (hand-picked)
  - Ending soon (last chance alerts)
  - New arrivals (fresh deals)
- **Progressive Loading**: Infinite scroll with shimmer loading states
- **Pull-to-Refresh**: Easy content updates

#### ❤️ Wishlist System
- **Firebase Integration**: Real-time wishlist synchronization
- **Price Tracking**: Monitor price changes on saved items
- **Smart Notifications**: Alerts when wishlist items go on sale
- **Availability Monitoring**: Track stock status of saved items

#### 🔔 Push Notification System
- **Firebase Cloud Messaging**: Reliable notification delivery
- **Smart Targeting**:
  - Interest-based notifications
  - Location-specific deals
  - Wishlist match alerts
  - Ending soon reminders
- **Scheduled Notifications**: Automatic alerts for time-sensitive deals

#### 💰 Monetization Features
- **Sponsored Content Integration**: Clear labeling and tracking
- **Affiliate Network Support**: Ready for Awin, CJ Affiliate, Rakuten, Amazon Associates
- **Google AdMob Integration**: Banner and interstitial ads
- **Analytics Tracking**: Firebase Analytics for performance monitoring

#### 🇿🇦 South African Market Integration
- **Local Retailer Support**: Integration ready for Takealot, Superbalist, Shoprite, Checkers, Pick n Pay
- **Location-Based Filtering**: City-specific deals and promotions
- **Currency Handling**: South African Rand (ZAR) pricing display

#### ⚡ Performance Optimizations
- **Image Caching**: Cached network images for fast loading
- **Offline Capabilities**: Local data persistence with Firebase
- **Data Efficiency**: Optimized for South African data costs
- **Progressive Loading**: Smooth infinite scroll with pagination

## Technical Architecture

### Frontend
- **Framework**: Flutter 3.0+ with Dart
- **State Management**: Provider pattern for reactive UI updates
- **UI Components**: Material Design 3 with custom theming
- **Navigation**: Go Router for type-safe routing
- **Image Handling**: Cached network images with progressive loading

### Backend
- **Authentication**: Firebase Auth with multi-provider support
- **Database**: Firebase Firestore for real-time data synchronization
- **Storage**: Firebase Storage for media assets
- **Notifications**: Firebase Cloud Messaging
- **Analytics**: Firebase Analytics for user behavior tracking

### Key Dependencies
```yaml
dependencies:
  flutter:
    sdk: flutter

  # Firebase Core
  firebase_core: ^2.24.2
  firebase_auth: ^4.15.3
  cloud_firestore: ^4.13.6
  firebase_storage: ^11.5.6
  firebase_messaging: ^14.7.10
  firebase_analytics: ^10.7.4
  google_sign_in: ^6.1.6
  flutter_local_notifications: ^16.3.2

  # UI and Navigation
  go_router: ^12.1.3
  flutter_staggered_grid_view: ^0.7.0
  cached_network_image: ^3.3.0
  shimmer: ^3.0.0

  # State Management
  provider: ^6.1.1

  # Networking and Data
  http: ^1.1.0
  dio: ^5.4.0
  json_annotation: ^4.8.1

  # Utilities
  intl: ^0.18.1
  shared_preferences: ^2.2.2
  connectivity_plus: ^5.0.2
  url_launcher: ^6.2.2
  package_info_plus: ^4.2.0

  # Google AdMob
  google_mobile_ads: ^4.0.0

  # Location
  geolocator: ^10.1.0
  geocoding: ^2.1.1

  # Animations
  lottie: ^2.7.0
  flutter_animate: ^4.3.0
```

## Project Structure

```
lib/
├── config/
│   ├── app_config.dart           # App-wide configuration and constants
│   └── firebase_config.dart      # Firebase configuration
├── models/
│   ├── user_profile.dart         # User profile data model
│   ├── campaign.dart             # Campaign/deal data model
│   └── wishlist_item.dart        # Wishlist item model
├── providers/
│   ├── auth_provider.dart        # Authentication state management
│   ├── user_profile_provider.dart # User profile management
│   ├── campaign_provider.dart    # Campaign data management
│   ├── wishlist_provider.dart    # Wishlist functionality
│   └── notification_provider.dart # Push notification handling
├── screens/
│   ├── auth/                     # Authentication screens
│   ├── onboarding/              # User onboarding flow
│   ├── home/                    # Main app screens
│   └── campaign/                # Campaign detail screens
├── services/
│   └── auth_service.dart        # Firebase authentication service
├── utils/
│   ├── time_utils.dart          # Time formatting utilities
│   └── notification_handler.dart # Local notification handling
├── widgets/
│   ├── campaign_card.dart       # Campaign display component
│   ├── custom_button.dart       # Reusable button component
│   ├── custom_text_field.dart   # Styled text input
│   ├── loading_shimmer.dart     # Loading state indicators
│   ├── section_header.dart      # Section title component
│   └── error_widget.dart        # Error state handling
└── main.dart                    # App entry point
```

## Getting Started

### Prerequisites
- Flutter 3.0 or higher
- Dart 3.0 or higher
- Firebase project with the following services enabled:
  - Authentication
  - Firestore Database
  - Storage
  - Cloud Messaging
  - Analytics
- Google AdMob account (optional)

### Installation
1. Clone the repository
2. Install dependencies: `flutter pub get`
3. Configure Firebase:
   - Add your `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
   - Update Firebase configuration in `lib/config/firebase_config.dart`
4. Run the app: `flutter run`

### Firebase Setup
1. Create a new Firebase project
2. Enable Authentication with Email/Password, Google, and Phone providers
3. Set up Firestore Database with the following collections:
   - `users` - User profiles
   - `campaigns` - Flash sale campaigns
   - `wishlist` - User wishlist items
   - `user_tokens` - FCM tokens for notifications
4. Configure Firebase Storage for image uploads
5. Set up Cloud Messaging for push notifications

## Key Features Implementation

### Authentication Flow
- Email/password registration and login
- Google Sign-in integration
- Phone number verification with SMS
- Password reset functionality
- Automatic profile creation in Firestore

### User Profile System
- Comprehensive interest categorization
- Location-based personalization
- Privacy and notification settings
- Real-time profile synchronization

### Campaign Management
- Real-time campaign loading from Firestore
- Smart filtering based on user interests and location
- Urgency indicators and countdown timers
- Infinite scroll with performance optimization

### Wishlist Features
- Add/remove campaigns from wishlist
- Price change notifications
- Availability tracking
- Batch operations for efficiency

### Notification System
- Topic-based subscriptions for interests
- Location-specific notifications
- Scheduled alerts for ending sales
- Rich notification content with action buttons

## Monetization Strategy

### Implemented Revenue Streams
1. **Sponsored Content**: Clearly labeled promoted campaigns
2. **Affiliate Commissions**: Integration framework for major networks
3. **Display Advertising**: Google AdMob integration
4. **Premium Placements**: Featured deal positioning

### South African Market Focus
- Local retailer integration framework
- ZAR currency display
- Data-efficient design for cost-conscious users
- City-specific deal targeting

## Performance Considerations

### Data Efficiency
- Image compression and CDN optimization
- Offline data caching
- Progressive loading strategies
- Minimal data usage tracking

### User Experience
- Smooth animations with Flutter Animate
- Shimmer loading states
- Pull-to-refresh functionality
- Error handling with retry mechanisms

## Future Enhancements

### Planned Features
- Advanced search and filtering
- Social sharing capabilities
- Push notification customization
- Enhanced analytics dashboard
- Multi-language support
- Dark mode theme

### Integration Opportunities
- Payment gateway integration
- Loyalty program features
- Social media authentication
- Advanced recommendation engine

## Contributing

This is a complete mobile application implementation based on the comprehensive requirements document. The app is ready for:

1. **Development Environment Setup**
2. **Firebase Configuration**
3. **Testing and Quality Assurance**
4. **App Store Deployment**
5. **Production Monitoring**

For technical support or feature requests, please refer to the codebase documentation and implementation details.

## License

Copyright © 2024 Promo Dodo. All rights reserved.

---

**Built with Flutter 💙 for the South African market 🇿🇦**