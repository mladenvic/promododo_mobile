// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campaign.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Campaign _$CampaignFromJson(Map<String, dynamic> json) => Campaign(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String,
      galleryImages: (json['galleryImages'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      brandName: json['brandName'] as String,
      brandLogo: json['brandLogo'] as String,
      type: $enumDecode(_$CampaignTypeEnumMap, json['type']),
      status: $enumDecode(_$CampaignStatusEnumMap, json['status']),
      urgencyLevel: $enumDecode(_$UrgencyLevelEnumMap, json['urgencyLevel']),
      originalPrice: (json['originalPrice'] as num).toDouble(),
      salePrice: (json['salePrice'] as num).toDouble(),
      discountPercentage: (json['discountPercentage'] as num).toDouble(),
      startTime: DateTime.parse(json['startTime'] as String),
      endTime: DateTime.parse(json['endTime'] as String),
      totalQuantity: json['totalQuantity'] as int,
      remainingQuantity: json['remainingQuantity'] as int,
      categories: (json['categories'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      targetInterests: (json['targetInterests'] as List<dynamic>?)
              ?.map((e) => $enumDecode(_$InterestCategoryEnumMap, e))
              .toList() ??
          const [],
      affiliateUrl: json['affiliateUrl'] as String?,
      retailerName: json['retailerName'] as String?,
      locationInfo: json['locationInfo'] == null
          ? null
          : LocationInfo.fromJson(json['locationInfo'] as Map<String, dynamic>),
      isSponsored: json['isSponsored'] as bool? ?? false,
      isFeatured: json['isFeatured'] as bool? ?? false,
      metadata:
          json['metadata'] as Map<String, dynamic>? ?? const <String, dynamic>{},
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$CampaignToJson(Campaign instance) => <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'imageUrl': instance.imageUrl,
      'galleryImages': instance.galleryImages,
      'brandName': instance.brandName,
      'brandLogo': instance.brandLogo,
      'type': _$CampaignTypeEnumMap[instance.type]!,
      'status': _$CampaignStatusEnumMap[instance.status]!,
      'urgencyLevel': _$UrgencyLevelEnumMap[instance.urgencyLevel]!,
      'originalPrice': instance.originalPrice,
      'salePrice': instance.salePrice,
      'discountPercentage': instance.discountPercentage,
      'startTime': instance.startTime.toIso8601String(),
      'endTime': instance.endTime.toIso8601String(),
      'totalQuantity': instance.totalQuantity,
      'remainingQuantity': instance.remainingQuantity,
      'categories': instance.categories,
      'targetInterests': instance.targetInterests
          .map((e) => _$InterestCategoryEnumMap[e]!)
          .toList(),
      'affiliateUrl': instance.affiliateUrl,
      'retailerName': instance.retailerName,
      'locationInfo': instance.locationInfo?.toJson(),
      'isSponsored': instance.isSponsored,
      'isFeatured': instance.isFeatured,
      'metadata': instance.metadata,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

const _$CampaignTypeEnumMap = {
  CampaignType.flashSale: 'flash_sale',
  CampaignType.limitedTime: 'limited_time',
  CampaignType.clearance: 'clearance',
  CampaignType.bundleDeal: 'bundle_deal',
  CampaignType.earlyAccess: 'early_access',
  CampaignType.memberExclusive: 'member_exclusive',
  CampaignType.affiliate: 'affiliate',
  CampaignType.sponsored: 'sponsored',
};

const _$CampaignStatusEnumMap = {
  CampaignStatus.draft: 'draft',
  CampaignStatus.scheduled: 'scheduled',
  CampaignStatus.active: 'active',
  CampaignStatus.paused: 'paused',
  CampaignStatus.ended: 'ended',
  CampaignStatus.cancelled: 'cancelled',
};

const _$UrgencyLevelEnumMap = {
  UrgencyLevel.low: 'low',
  UrgencyLevel.medium: 'medium',
  UrgencyLevel.high: 'high',
  UrgencyLevel.hot: 'hot',
  UrgencyLevel.critical: 'critical',
};

const _$InterestCategoryEnumMap = {
  InterestCategory.haircutsBarbershops: 'haircuts_barbershops',
  InterestCategory.beautySalons: 'beauty_salons',
  InterestCategory.nailManicure: 'nail_manicure',
  InterestCategory.spasMassages: 'spas_massages',
  InterestCategory.skincareClinics: 'skincare_clinics',
  InterestCategory.gymsFitness: 'gyms_fitness',
  InterestCategory.yogaPilates: 'yoga_pilates',
  InterestCategory.clothingMens: 'clothing_mens',
  InterestCategory.clothingWomens: 'clothing_womens',
  InterestCategory.clothingUnisex: 'clothing_unisex',
  InterestCategory.clothingStreetwear: 'clothing_streetwear',
  InterestCategory.clothingLuxury: 'clothing_luxury',
  InterestCategory.clothingBudget: 'clothing_budget',
  InterestCategory.shoesSneakers: 'shoes_sneakers',
  InterestCategory.shoesFormal: 'shoes_formal',
  InterestCategory.shoesSports: 'shoes_sports',
  InterestCategory.shoesLuxury: 'shoes_luxury',
  InterestCategory.accessoriesJewelry: 'accessories_jewelry',
  InterestCategory.restaurantsFastFood: 'restaurants_fast_food',
  InterestCategory.restaurantsCasual: 'restaurants_casual',
  InterestCategory.restaurantsFineDining: 'restaurants_fine_dining',
  InterestCategory.restaurantsTakeaway: 'restaurants_takeaway',
  InterestCategory.restaurantsBuffets: 'restaurants_buffets',
  InterestCategory.cafessCoffee: 'cafes_coffee',
  InterestCategory.dessertIceCream: 'dessert_ice_cream',
  InterestCategory.nightlifeBars: 'nightlife_bars',
  InterestCategory.nightlifeClubs: 'nightlife_clubs',
  InterestCategory.nightlifeLounges: 'nightlife_lounges',
  InterestCategory.eventsConcerts: 'events_concerts',
  InterestCategory.eventsFestivals: 'events_festivals',
  InterestCategory.eventsTheatre: 'events_theatre',
  InterestCategory.eventsSports: 'events_sports',
  InterestCategory.gamingEsports: 'gaming_esports',
  InterestCategory.electronicsTech: 'electronics_tech',
  InterestCategory.grocerySupermarkets: 'grocery_supermarkets',
  InterestCategory.healthFood: 'health_food',
  InterestCategory.pharmaciesWellness: 'pharmacies_wellness',
  InterestCategory.bookstoresStationery: 'bookstores_stationery',
  InterestCategory.mobileGadgetRepairs: 'mobile_gadget_repairs',
  InterestCategory.carWashAuto: 'car_wash_auto',
  InterestCategory.tailorsDryCleaning: 'tailors_dry_cleaning',
  InterestCategory.shoeRepairs: 'shoe_repairs',
  InterestCategory.keyCutting: 'key_cutting',
  InterestCategory.homeDecorFurniture: 'home_decor_furniture',
  InterestCategory.floristsGifts: 'florists_gifts',
  InterestCategory.petStoresGrooming: 'pet_stores_grooming',
  InterestCategory.kidsFamilyActivities: 'kids_family_activities',
  InterestCategory.travelTourism: 'travel_tourism',
  InterestCategory.flightsHotels: 'flights_hotels',
  InterestCategory.carRentals: 'car_rentals',
  InterestCategory.educationCourses: 'education_courses',
  InterestCategory.workshopsClasses: 'workshops_classes',
  InterestCategory.onlineLearning: 'online_learning',
  InterestCategory.financeBanking: 'finance_banking',
  InterestCategory.creditCards: 'credit_cards',
  InterestCategory.loansInsurance: 'loans_insurance',
  InterestCategory.subscriptionServices: 'subscription_services',
  InterestCategory.streamingServices: 'streaming_services',
  InterestCategory.gymSubscriptions: 'gym_subscriptions',
  InterestCategory.appSubscriptions: 'app_subscriptions',
  InterestCategory.magazineSubscriptions: 'magazine_subscriptions',
};

LocationInfo _$LocationInfoFromJson(Map<String, dynamic> json) => LocationInfo(
      country: json['country'] as String,
      city: json['city'] as String?,
      region: json['region'] as String?,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      radiusKm: (json['radiusKm'] as num?)?.toDouble(),
      isLocationSpecific: json['isLocationSpecific'] as bool? ?? false,
    );

Map<String, dynamic> _$LocationInfoToJson(LocationInfo instance) =>
    <String, dynamic>{
      'country': instance.country,
      'city': instance.city,
      'region': instance.region,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'radiusKm': instance.radiusKm,
      'isLocationSpecific': instance.isLocationSpecific,
    };

T $enumDecode<T>(
  Map<T, Object> enumValues,
  Object? source, {
  T? unknownValue,
}) {
  if (source == null) {
    throw ArgumentError(
      'A value must be provided. Supported values: '
      '${enumValues.values.join(', ')}',
    );
  }

  return enumValues.entries.singleWhere(
    (e) => e.value == source,
    orElse: () {
      if (unknownValue == null) {
        throw ArgumentError(
          '`$source` is not one of the supported values: '
          '${enumValues.values.join(', ')}',
        );
      }
      return MapEntry(unknownValue, enumValues.values.first);
    },
  ).key;
}