// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserProfile _$UserProfileFromJson(Map<String, dynamic> json) => UserProfile(
      id: json['id'] as String,
      email: json['email'] as String,
      displayName: json['displayName'] as String?,
      photoURL: json['photoURL'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      gender: $enumDecodeNullable(_$GenderEnumMap, json['gender']),
      city: json['city'] as String?,
      locationEnabled: json['locationEnabled'] as bool? ?? false,
      interests: (json['interests'] as List<dynamic>?)
              ?.map((e) => $enumDecode(_$InterestCategoryEnumMap, e))
              .toList() ??
          const [],
      notificationSettings: NotificationSettings.fromJson(
          json['notificationSettings'] as Map<String, dynamic>),
      privacySettings: PrivacySettings.fromJson(
          json['privacySettings'] as Map<String, dynamic>),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$UserProfileToJson(UserProfile instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'displayName': instance.displayName,
      'photoURL': instance.photoURL,
      'phoneNumber': instance.phoneNumber,
      'gender': _$GenderEnumMap[instance.gender],
      'city': instance.city,
      'locationEnabled': instance.locationEnabled,
      'interests': instance.interests
          .map((e) => _$InterestCategoryEnumMap[e]!)
          .toList(),
      'notificationSettings': instance.notificationSettings.toJson(),
      'privacySettings': instance.privacySettings.toJson(),
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

const _$GenderEnumMap = {
  Gender.male: 'male',
  Gender.female: 'female',
  Gender.other: 'other',
  Gender.preferNotToSay: 'prefer_not_to_say',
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

NotificationSettings _$NotificationSettingsFromJson(
        Map<String, dynamic> json) =>
    NotificationSettings(
      flashSaleAlerts: json['flashSaleAlerts'] as bool? ?? true,
      wishlistMatches: json['wishlistMatches'] as bool? ?? true,
      brandFollowUpdates: json['brandFollowUpdates'] as bool? ?? true,
      endingSoonAlerts: json['endingSoonAlerts'] as bool? ?? true,
      weeklyDigest: json['weeklyDigest'] as bool? ?? false,
      marketingEmails: json['marketingEmails'] as bool? ?? false,
      preferredTimes: (json['preferredTimes'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const ['09:00', '18:00'],
    );

Map<String, dynamic> _$NotificationSettingsToJson(
        NotificationSettings instance) =>
    <String, dynamic>{
      'flashSaleAlerts': instance.flashSaleAlerts,
      'wishlistMatches': instance.wishlistMatches,
      'brandFollowUpdates': instance.brandFollowUpdates,
      'endingSoonAlerts': instance.endingSoonAlerts,
      'weeklyDigest': instance.weeklyDigest,
      'marketingEmails': instance.marketingEmails,
      'preferredTimes': instance.preferredTimes,
    };

PrivacySettings _$PrivacySettingsFromJson(Map<String, dynamic> json) =>
    PrivacySettings(
      shareLocation: json['shareLocation'] as bool? ?? false,
      shareActivity: json['shareActivity'] as bool? ?? false,
      personalizedAds: json['personalizedAds'] as bool? ?? true,
      dataCollection: json['dataCollection'] as bool? ?? true,
      thirdPartySharing: json['thirdPartySharing'] as bool? ?? false,
    );

Map<String, dynamic> _$PrivacySettingsToJson(PrivacySettings instance) =>
    <String, dynamic>{
      'shareLocation': instance.shareLocation,
      'shareActivity': instance.shareActivity,
      'personalizedAds': instance.personalizedAds,
      'dataCollection': instance.dataCollection,
      'thirdPartySharing': instance.thirdPartySharing,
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

T? $enumDecodeNullable<T>(
  Map<T, Object> enumValues,
  Object? source, {
  T? unknownValue,
}) {
  if (source == null) {
    return null;
  }
  return $enumDecode<T>(enumValues, source, unknownValue: unknownValue);
}