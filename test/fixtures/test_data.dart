import '../../lib/models/campaign.dart';
import '../../lib/models/user_profile.dart';
import '../../lib/models/wishlist_item.dart';

class TestData {
  // Test Users
  static UserProfile get testUser => UserProfile(
        id: 'test_user_123',
        email: 'test@promododo.com',
        displayName: 'Test User',
        photoURL: 'https://example.com/avatar.jpg',
        phoneNumber: '+27123456789',
        gender: Gender.male,
        city: 'Cape Town',
        locationEnabled: true,
        interests: [
          InterestCategory.clothingMens,
          InterestCategory.electronicsTech,
          InterestCategory.gymsFitness,
          InterestCategory.restaurantsCasual,
        ],
        notificationSettings: const NotificationSettings(
          flashSaleAlerts: true,
          wishlistMatches: true,
          endingSoonAlerts: true,
        ),
        privacySettings: const PrivacySettings(
          shareLocation: true,
          personalizedAds: true,
        ),
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 15),
      );

  static UserProfile get femaleUser => UserProfile(
        id: 'female_user_456',
        email: 'jane@promododo.com',
        displayName: 'Jane Doe',
        gender: Gender.female,
        city: 'Johannesburg',
        locationEnabled: false,
        interests: [
          InterestCategory.beautySalons,
          InterestCategory.clothingWomens,
          InterestCategory.cafessCoffee,
        ],
        notificationSettings: const NotificationSettings(),
        privacySettings: const PrivacySettings(),
        createdAt: DateTime(2024, 2, 1),
        updatedAt: DateTime(2024, 2, 10),
      );

  // Test Campaigns
  static List<Campaign> get sampleCampaigns => [
        flashSaleCampaign,
        sponsoredCampaign,
        endingSoonCampaign,
        newCampaign,
        featuredCampaign,
      ];

  static Campaign get flashSaleCampaign => Campaign(
        id: 'campaign_001',
        title: 'Nike Air Max Flash Sale',
        description: 'Limited time offer on Nike Air Max shoes. Get up to 50% off on selected models.',
        imageUrl: 'https://example.com/nike-airmax.jpg',
        galleryImages: [
          'https://example.com/nike-1.jpg',
          'https://example.com/nike-2.jpg',
        ],
        brandName: 'Nike',
        brandLogo: 'https://example.com/nike-logo.jpg',
        type: CampaignType.flashSale,
        status: CampaignStatus.active,
        urgencyLevel: UrgencyLevel.high,
        originalPrice: 2499.00,
        salePrice: 1249.50,
        discountPercentage: 50.0,
        startTime: DateTime.now().subtract(const Duration(hours: 2)),
        endTime: DateTime.now().add(const Duration(hours: 22)),
        totalQuantity: 100,
        remainingQuantity: 25,
        categories: ['Footwear', 'Sports', 'Men'],
        targetInterests: [
          InterestCategory.shoesSneakers,
          InterestCategory.clothingMens,
          InterestCategory.gymsFitness,
        ],
        locationInfo: const LocationInfo(
          country: 'South Africa',
          isLocationSpecific: false,
        ),
        isSponsored: false,
        isFeatured: true,
        metadata: {'priority': 'high', 'campaign_type': 'flash_sale'},
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
        updatedAt: DateTime.now().subtract(const Duration(hours: 1)),
      );

  static Campaign get sponsoredCampaign => Campaign(
        id: 'campaign_002',
        title: 'Samsung Galaxy Deals',
        description: 'Exclusive Samsung smartphone deals. Trade in your old phone for extra savings.',
        imageUrl: 'https://example.com/samsung-galaxy.jpg',
        galleryImages: ['https://example.com/samsung-1.jpg'],
        brandName: 'Samsung',
        brandLogo: 'https://example.com/samsung-logo.jpg',
        type: CampaignType.sponsored,
        status: CampaignStatus.active,
        urgencyLevel: UrgencyLevel.medium,
        originalPrice: 12999.00,
        salePrice: 9999.00,
        discountPercentage: 23.0,
        startTime: DateTime.now().subtract(const Duration(days: 1)),
        endTime: DateTime.now().add(const Duration(days: 5)),
        totalQuantity: 50,
        remainingQuantity: 35,
        categories: ['Electronics', 'Smartphones'],
        targetInterests: [InterestCategory.electronicsTech],
        isSponsored: true,
        isFeatured: false,
        metadata: {'sponsor_tier': 'premium'},
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
        updatedAt: DateTime.now(),
      );

  static Campaign get endingSoonCampaign => Campaign(
        id: 'campaign_003',
        title: 'Beauty Box Clearance',
        description: 'Last chance! Beauty products clearance sale ending soon.',
        imageUrl: 'https://example.com/beauty-box.jpg',
        galleryImages: [],
        brandName: 'BeautyWorld',
        brandLogo: 'https://example.com/beauty-logo.jpg',
        type: CampaignType.clearance,
        status: CampaignStatus.active,
        urgencyLevel: UrgencyLevel.critical,
        originalPrice: 899.00,
        salePrice: 299.00,
        discountPercentage: 67.0,
        startTime: DateTime.now().subtract(const Duration(days: 3)),
        endTime: DateTime.now().add(const Duration(hours: 3)),
        totalQuantity: 20,
        remainingQuantity: 3,
        categories: ['Beauty', 'Skincare'],
        targetInterests: [
          InterestCategory.beautySalons,
          InterestCategory.skincareClinics,
        ],
        locationInfo: const LocationInfo(
          country: 'South Africa',
          city: 'Cape Town',
          isLocationSpecific: true,
        ),
        isSponsored: false,
        isFeatured: false,
        metadata: {'clearance': true},
        createdAt: DateTime.now().subtract(const Duration(days: 4)),
        updatedAt: DateTime.now().subtract(const Duration(minutes: 30)),
      );

  static Campaign get newCampaign => Campaign(
        id: 'campaign_004',
        title: 'Fresh Coffee Subscription',
        description: 'New! Premium coffee subscription service. First month 50% off.',
        imageUrl: 'https://example.com/coffee.jpg',
        galleryImages: ['https://example.com/coffee-beans.jpg'],
        brandName: 'Coffee House',
        brandLogo: 'https://example.com/coffee-logo.jpg',
        type: CampaignType.limitedTime,
        status: CampaignStatus.active,
        urgencyLevel: UrgencyLevel.low,
        originalPrice: 299.00,
        salePrice: 149.50,
        discountPercentage: 50.0,
        startTime: DateTime.now().subtract(const Duration(hours: 1)),
        endTime: DateTime.now().add(const Duration(days: 14)),
        totalQuantity: 1000,
        remainingQuantity: 980,
        categories: ['Food', 'Beverages', 'Subscription'],
        targetInterests: [InterestCategory.cafessCoffee],
        isSponsored: false,
        isFeatured: false,
        metadata: {'subscription': true, 'recurring': true},
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
        updatedAt: DateTime.now().subtract(const Duration(minutes: 15)),
      );

  static Campaign get featuredCampaign => Campaign(
        id: 'campaign_005',
        title: 'Gym Membership Special',
        description: 'Featured deal: 3 months gym membership with personal trainer sessions.',
        imageUrl: 'https://example.com/gym.jpg',
        galleryImages: [],
        brandName: 'FitLife Gym',
        brandLogo: 'https://example.com/gym-logo.jpg',
        type: CampaignType.memberExclusive,
        status: CampaignStatus.active,
        urgencyLevel: UrgencyLevel.medium,
        originalPrice: 1499.00,
        salePrice: 999.00,
        discountPercentage: 33.0,
        startTime: DateTime.now().subtract(const Duration(hours: 6)),
        endTime: DateTime.now().add(const Duration(days: 7)),
        totalQuantity: 30,
        remainingQuantity: 18,
        categories: ['Fitness', 'Health', 'Membership'],
        targetInterests: [
          InterestCategory.gymsFitness,
          InterestCategory.yogaPilates,
        ],
        locationInfo: const LocationInfo(
          country: 'South Africa',
          city: 'Durban',
          isLocationSpecific: true,
        ),
        isSponsored: false,
        isFeatured: true,
        metadata: {'membership_type': 'premium'},
        createdAt: DateTime.now().subtract(const Duration(hours: 8)),
        updatedAt: DateTime.now().subtract(const Duration(hours: 2)),
      );

  // Test Wishlist Items
  static List<WishlistItem> get sampleWishlistItems => [
        WishlistItem.fromCampaign(flashSaleCampaign, testUser.id),
        WishlistItem.fromCampaign(endingSoonCampaign, testUser.id),
      ];

  // Test Data for Different Scenarios
  static Map<String, dynamic> get validUserData => {
        'email': 'newuser@promododo.com',
        'password': 'SecurePass123!',
        'displayName': 'New User',
        'gender': 'male',
        'city': 'Cape Town',
        'interests': ['clothing_mens', 'electronics_tech'],
      };

  static Map<String, dynamic> get invalidUserData => {
        'email': 'invalid-email',
        'password': '123',
        'displayName': '',
      };

  // Mock Firestore Data
  static Map<String, dynamic> get firestoreUsers => {
        'test_user_123': testUser.toJson(),
        'female_user_456': femaleUser.toJson(),
      };

  static Map<String, dynamic> get firestoreCampaigns => {
        for (var campaign in sampleCampaigns) campaign.id: campaign.toJson(),
      };

  static Map<String, dynamic> get firestoreWishlist => {
        for (var item in sampleWishlistItems) item.id: item.toJson(),
      };

  // Error Scenarios
  static FirebaseAuthException get invalidEmailError => FirebaseAuthException(
        code: 'invalid-email',
        message: 'The email address is not valid.',
      );

  static FirebaseAuthException get userNotFoundError => FirebaseAuthException(
        code: 'user-not-found',
        message: 'No user found for that email.',
      );

  static FirebaseAuthException get wrongPasswordError => FirebaseAuthException(
        code: 'wrong-password',
        message: 'Wrong password provided.',
      );

  static FirebaseAuthException get weakPasswordError => FirebaseAuthException(
        code: 'weak-password',
        message: 'The password provided is too weak.',
      );

  static FirebaseAuthException get emailAlreadyInUseError => FirebaseAuthException(
        code: 'email-already-in-use',
        message: 'An account already exists with this email address.',
      );
}