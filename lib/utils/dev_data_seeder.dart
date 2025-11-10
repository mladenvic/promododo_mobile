import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/campaign.dart';
import '../models/user_profile.dart';
import '../test/fixtures/test_data.dart';

class DevDataSeeder {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Seeds the development environment with sample data
  static Future<void> seedDevelopmentData() async {
    try {
      print('🌱 Starting development data seeding...');

      await Future.wait([
        _seedCampaigns(),
        _seedSampleUsers(),
        _createIndexes(),
      ]);

      print('✅ Development data seeding completed successfully!');
    } catch (e) {
      print('❌ Error seeding development data: $e');
      rethrow;
    }
  }

  /// Seeds sample campaigns for testing
  static Future<void> _seedCampaigns() async {
    print('📦 Seeding sample campaigns...');

    final campaigns = TestData.sampleCampaigns;
    final batch = _firestore.batch();

    for (final campaign in campaigns) {
      final docRef = _firestore.collection('campaigns').doc(campaign.id);
      batch.set(docRef, campaign.toJson());
    }

    // Add additional development campaigns
    final additionalCampaigns = _generateAdditionalCampaigns();
    for (final campaign in additionalCampaigns) {
      final docRef = _firestore.collection('campaigns').doc(campaign.id);
      batch.set(docRef, campaign.toJson());
    }

    await batch.commit();
    print('✅ Campaigns seeded: ${campaigns.length + additionalCampaigns.length} items');
  }

  /// Seeds sample users for testing
  static Future<void> _seedSampleUsers() async {
    print('👥 Seeding sample users...');

    final users = [TestData.testUser, TestData.femaleUser];
    final batch = _firestore.batch();

    for (final user in users) {
      final docRef = _firestore.collection('users').doc(user.id);
      batch.set(docRef, user.toJson());
    }

    await batch.commit();
    print('✅ Users seeded: ${users.length} items');
  }

  /// Creates necessary Firestore indexes
  static Future<void> _createIndexes() async {
    print('🔍 Creating Firestore indexes...');

    // Note: Firestore indexes are typically created automatically
    // when queries are run. This is a placeholder for complex queries
    // that might need composite indexes.

    try {
      // Test a complex query to trigger index creation
      await _firestore
          .collection('campaigns')
          .where('status', isEqualTo: 'active')
          .where('endTime', isGreaterThan: DateTime.now())
          .orderBy('endTime')
          .orderBy('createdAt', descending: true)
          .limit(1)
          .get();

      print('✅ Indexes verified');
    } catch (e) {
      print('⚠️  Index creation may be needed: $e');
    }
  }

  /// Generates additional development campaigns
  static List<Campaign> _generateAdditionalCampaigns() {
    final now = DateTime.now();
    return [
      // Clothing campaigns
      Campaign(
        id: 'dev_campaign_clothing_001',
        title: 'Zara Summer Collection',
        description: 'Latest summer fashion at incredible prices',
        imageUrl: 'https://picsum.photos/400/300?random=101',
        brandName: 'Zara',
        brandLogo: 'https://picsum.photos/100/100?random=201',
        type: CampaignType.flashSale,
        status: CampaignStatus.active,
        urgencyLevel: UrgencyLevel.medium,
        originalPrice: 899.00,
        salePrice: 499.00,
        discountPercentage: 44.0,
        startTime: now.subtract(const Duration(hours: 4)),
        endTime: now.add(const Duration(days: 2)),
        totalQuantity: 200,
        remainingQuantity: 156,
        categories: ['Fashion', 'Clothing', 'Summer'],
        targetInterests: [InterestCategory.clothingWomens, InterestCategory.clothingMens],
        locationInfo: const LocationInfo(country: 'South Africa'),
        createdAt: now.subtract(const Duration(hours: 5)),
        updatedAt: now.subtract(const Duration(minutes: 30)),
      ),

      // Electronics campaign
      Campaign(
        id: 'dev_campaign_electronics_001',
        title: 'Apple MacBook Pro Deal',
        description: 'Professional laptop at student-friendly prices',
        imageUrl: 'https://picsum.photos/400/300?random=102',
        brandName: 'Apple',
        brandLogo: 'https://picsum.photos/100/100?random=202',
        type: CampaignType.limitedTime,
        status: CampaignStatus.active,
        urgencyLevel: UrgencyLevel.high,
        originalPrice: 34999.00,
        salePrice: 29999.00,
        discountPercentage: 14.0,
        startTime: now.subtract(const Duration(days: 1)),
        endTime: now.add(const Duration(days: 3)),
        totalQuantity: 25,
        remainingQuantity: 8,
        categories: ['Electronics', 'Laptops', 'Professional'],
        targetInterests: [InterestCategory.electronicsTech],
        isSponsored: true,
        createdAt: now.subtract(const Duration(days: 2)),
        updatedAt: now.subtract(const Duration(hours: 1)),
      ),

      // Restaurant campaign
      Campaign(
        id: 'dev_campaign_restaurant_001',
        title: 'Nandos Family Feast',
        description: 'Feed the whole family with our special combo deals',
        imageUrl: 'https://picsum.photos/400/300?random=103',
        brandName: 'Nandos',
        brandLogo: 'https://picsum.photos/100/100?random=203',
        type: CampaignType.bundleDeal,
        status: CampaignStatus.active,
        urgencyLevel: UrgencyLevel.low,
        originalPrice: 299.00,
        salePrice: 199.00,
        discountPercentage: 33.0,
        startTime: now.subtract(const Duration(hours: 2)),
        endTime: now.add(const Duration(days: 7)),
        totalQuantity: 500,
        remainingQuantity: 423,
        categories: ['Food', 'Family', 'Chicken'],
        targetInterests: [InterestCategory.restaurantsCasual, InterestCategory.restaurantsFastFood],
        locationInfo: const LocationInfo(
          country: 'South Africa',
          city: 'Cape Town',
          isLocationSpecific: true,
        ),
        createdAt: now.subtract(const Duration(hours: 3)),
        updatedAt: now.subtract(const Duration(minutes: 15)),
      ),

      // Fitness campaign
      Campaign(
        id: 'dev_campaign_fitness_001',
        title: 'Virgin Active Membership',
        description: 'Get fit with premium gym facilities and classes',
        imageUrl: 'https://picsum.photos/400/300?random=104',
        brandName: 'Virgin Active',
        brandLogo: 'https://picsum.photos/100/100?random=204',
        type: CampaignType.memberExclusive,
        status: CampaignStatus.active,
        urgencyLevel: UrgencyLevel.medium,
        originalPrice: 899.00,
        salePrice: 599.00,
        discountPercentage: 33.0,
        startTime: now.subtract(const Duration(hours: 8)),
        endTime: now.add(const Duration(days: 14)),
        totalQuantity: 100,
        remainingQuantity: 67,
        categories: ['Fitness', 'Health', 'Membership'],
        targetInterests: [InterestCategory.gymsFitness],
        isFeatured: true,
        createdAt: now.subtract(const Duration(hours: 10)),
        updatedAt: now.subtract(const Duration(hours: 4)),
      ),

      // Beauty campaign
      Campaign(
        id: 'dev_campaign_beauty_001',
        title: 'Clicks Beauty Sale',
        description: 'Premium skincare and cosmetics at unbeatable prices',
        imageUrl: 'https://picsum.photos/400/300?random=105',
        brandName: 'Clicks',
        brandLogo: 'https://picsum.photos/100/100?random=205',
        type: CampaignType.clearance,
        status: CampaignStatus.active,
        urgencyLevel: UrgencyLevel.high,
        originalPrice: 599.00,
        salePrice: 299.00,
        discountPercentage: 50.0,
        startTime: now.subtract(const Duration(days: 2)),
        endTime: now.add(const Duration(hours: 18)),
        totalQuantity: 75,
        remainingQuantity: 12,
        categories: ['Beauty', 'Skincare', 'Cosmetics'],
        targetInterests: [InterestCategory.beautySalons, InterestCategory.skincareClinics],
        createdAt: now.subtract(const Duration(days: 3)),
        updatedAt: now.subtract(const Duration(minutes: 45)),
      ),
    ];
  }

  /// Clears all development data
  static Future<void> clearDevelopmentData() async {
    print('🧹 Clearing development data...');

    try {
      final batch = _firestore.batch();

      // Delete test campaigns
      final campaigns = await _firestore.collection('campaigns').get();
      for (final doc in campaigns.docs) {
        if (doc.id.startsWith('dev_') || doc.id.startsWith('campaign_')) {
          batch.delete(doc.reference);
        }
      }

      // Delete test users
      final users = await _firestore.collection('users').get();
      for (final doc in users.docs) {
        if (doc.id.startsWith('test_') || doc.id.contains('test')) {
          batch.delete(doc.reference);
        }
      }

      await batch.commit();
      print('✅ Development data cleared');
    } catch (e) {
      print('❌ Error clearing development data: $e');
      rethrow;
    }
  }

  /// Seeds data for specific testing scenarios
  static Future<void> seedTestScenario(String scenario) async {
    print('🎭 Seeding test scenario: $scenario');

    switch (scenario) {
      case 'empty_state':
        await clearDevelopmentData();
        break;
      case 'heavy_load':
        await _seedHeavyLoadData();
        break;
      case 'ending_soon':
        await _seedEndingSoonCampaigns();
        break;
      case 'network_error':
        // This would be handled by test infrastructure
        break;
      default:
        await seedDevelopmentData();
    }
  }

  /// Seeds data for heavy load testing
  static Future<void> _seedHeavyLoadData() async {
    print('🔥 Seeding heavy load data...');

    final campaigns = <Campaign>[];
    final now = DateTime.now();

    for (int i = 0; i < 100; i++) {
      campaigns.add(Campaign(
        id: 'load_test_$i',
        title: 'Load Test Campaign $i',
        description: 'This is a load test campaign for performance testing',
        imageUrl: 'https://picsum.photos/400/300?random=${100 + i}',
        brandName: 'Brand $i',
        brandLogo: 'https://picsum.photos/100/100?random=${200 + i}',
        type: CampaignType.flashSale,
        status: CampaignStatus.active,
        urgencyLevel: UrgencyLevel.values[i % UrgencyLevel.values.length],
        originalPrice: 100.0 + (i * 10),
        salePrice: 50.0 + (i * 5),
        discountPercentage: 50.0,
        startTime: now.subtract(Duration(hours: i % 24)),
        endTime: now.add(Duration(days: (i % 7) + 1)),
        totalQuantity: 100,
        remainingQuantity: 100 - (i % 100),
        categories: ['Category ${i % 5}'],
        targetInterests: [InterestCategory.values[i % InterestCategory.values.length]],
        createdAt: now.subtract(Duration(hours: i + 1)),
        updatedAt: now.subtract(Duration(minutes: i)),
      ));
    }

    final batch = _firestore.batch();
    for (final campaign in campaigns) {
      final docRef = _firestore.collection('campaigns').doc(campaign.id);
      batch.set(docRef, campaign.toJson());
    }

    await batch.commit();
    print('✅ Heavy load data seeded: ${campaigns.length} campaigns');
  }

  /// Seeds campaigns that are ending soon for urgency testing
  static Future<void> _seedEndingSoonCampaigns() async {
    print('⏰ Seeding ending soon campaigns...');

    final campaigns = <Campaign>[];
    final now = DateTime.now();

    for (int i = 1; i <= 10; i++) {
      campaigns.add(Campaign(
        id: 'ending_soon_$i',
        title: 'Ending Soon Campaign $i',
        description: 'This campaign is ending very soon!',
        imageUrl: 'https://picsum.photos/400/300?random=${300 + i}',
        brandName: 'Urgent Brand $i',
        brandLogo: 'https://picsum.photos/100/100?random=${400 + i}',
        type: CampaignType.flashSale,
        status: CampaignStatus.active,
        urgencyLevel: UrgencyLevel.critical,
        originalPrice: 500.0,
        salePrice: 250.0,
        discountPercentage: 50.0,
        startTime: now.subtract(const Duration(days: 1)),
        endTime: now.add(Duration(minutes: i * 30)), // Ending in 30min to 5hrs
        totalQuantity: 50,
        remainingQuantity: i * 2, // Low stock
        categories: ['Urgent', 'Limited Time'],
        targetInterests: [InterestCategory.clothingMens],
        createdAt: now.subtract(const Duration(days: 2)),
        updatedAt: now.subtract(const Duration(minutes: 10)),
      ));
    }

    final batch = _firestore.batch();
    for (final campaign in campaigns) {
      final docRef = _firestore.collection('campaigns').doc(campaign.id);
      batch.set(docRef, campaign.toJson());
    }

    await batch.commit();
    print('✅ Ending soon campaigns seeded: ${campaigns.length} campaigns');
  }
}