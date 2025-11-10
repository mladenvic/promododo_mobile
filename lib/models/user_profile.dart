import 'package:json_annotation/json_annotation.dart';

part 'user_profile.g.dart';

@JsonSerializable()
class UserProfile {
  final String id;
  final String email;
  final String? displayName;
  final String? photoURL;
  final String? phoneNumber;
  final Gender? gender;
  final String? city;
  final bool locationEnabled;
  final List<InterestCategory> interests;
  final NotificationSettings notificationSettings;
  final PrivacySettings privacySettings;
  final DateTime createdAt;
  final DateTime updatedAt;

  const UserProfile({
    required this.id,
    required this.email,
    this.displayName,
    this.photoURL,
    this.phoneNumber,
    this.gender,
    this.city,
    this.locationEnabled = false,
    this.interests = const [],
    required this.notificationSettings,
    required this.privacySettings,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) =>
      _$UserProfileFromJson(json);

  Map<String, dynamic> toJson() => _$UserProfileToJson(this);

  UserProfile copyWith({
    String? id,
    String? email,
    String? displayName,
    String? photoURL,
    String? phoneNumber,
    Gender? gender,
    String? city,
    bool? locationEnabled,
    List<InterestCategory>? interests,
    NotificationSettings? notificationSettings,
    PrivacySettings? privacySettings,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserProfile(
      id: id ?? this.id,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      photoURL: photoURL ?? this.photoURL,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      gender: gender ?? this.gender,
      city: city ?? this.city,
      locationEnabled: locationEnabled ?? this.locationEnabled,
      interests: interests ?? this.interests,
      notificationSettings: notificationSettings ?? this.notificationSettings,
      privacySettings: privacySettings ?? this.privacySettings,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

enum Gender {
  @JsonValue('male')
  male,
  @JsonValue('female')
  female,
  @JsonValue('other')
  other,
  @JsonValue('prefer_not_to_say')
  preferNotToSay,
}

enum InterestCategory {
  // Personal Care
  @JsonValue('haircuts_barbershops')
  haircutsBarbershops,
  @JsonValue('beauty_salons')
  beautySalons,
  @JsonValue('nail_manicure')
  nailManicure,
  @JsonValue('spas_massages')
  spasMassages,
  @JsonValue('skincare_clinics')
  skincareClinics,

  // Fitness
  @JsonValue('gyms_fitness')
  gymsFitness,
  @JsonValue('yoga_pilates')
  yogaPilates,

  // Fashion
  @JsonValue('clothing_mens')
  clothingMens,
  @JsonValue('clothing_womens')
  clothingWomens,
  @JsonValue('clothing_unisex')
  clothingUnisex,
  @JsonValue('clothing_streetwear')
  clothingStreetwear,
  @JsonValue('clothing_luxury')
  clothingLuxury,
  @JsonValue('clothing_budget')
  clothingBudget,
  @JsonValue('shoes_sneakers')
  shoesSneakers,
  @JsonValue('shoes_formal')
  shoesFormal,
  @JsonValue('shoes_sports')
  shoesSports,
  @JsonValue('shoes_luxury')
  shoesLuxury,
  @JsonValue('accessories_jewelry')
  accessoriesJewelry,

  // Food & Dining
  @JsonValue('restaurants_fast_food')
  restaurantsFastFood,
  @JsonValue('restaurants_casual')
  restaurantsCasual,
  @JsonValue('restaurants_fine_dining')
  restaurantsFineDining,
  @JsonValue('restaurants_takeaway')
  restaurantsTakeaway,
  @JsonValue('restaurants_buffets')
  restaurantsBuffets,
  @JsonValue('cafes_coffee')
  cafessCoffee,
  @JsonValue('dessert_ice_cream')
  dessertIceCream,

  // Entertainment
  @JsonValue('nightlife_bars')
  nightlifeBars,
  @JsonValue('nightlife_clubs')
  nightlifeClubs,
  @JsonValue('nightlife_lounges')
  nightlifeLounges,
  @JsonValue('events_concerts')
  eventsConcerts,
  @JsonValue('events_festivals')
  eventsFestivals,
  @JsonValue('events_theatre')
  eventsTheatre,
  @JsonValue('events_sports')
  eventsSports,
  @JsonValue('gaming_esports')
  gamingEsports,

  // Shopping
  @JsonValue('electronics_tech')
  electronicsTech,
  @JsonValue('grocery_supermarkets')
  grocerySupermarkets,
  @JsonValue('health_food')
  healthFood,
  @JsonValue('pharmacies_wellness')
  pharmaciesWellness,
  @JsonValue('bookstores_stationery')
  bookstoresStationery,

  // Services
  @JsonValue('mobile_gadget_repairs')
  mobileGadgetRepairs,
  @JsonValue('car_wash_auto')
  carWashAuto,
  @JsonValue('tailors_dry_cleaning')
  tailorsDryCleaning,
  @JsonValue('shoe_repairs')
  shoeRepairs,
  @JsonValue('key_cutting')
  keyCutting,

  // Lifestyle
  @JsonValue('home_decor_furniture')
  homeDecorFurniture,
  @JsonValue('florists_gifts')
  floristsGifts,
  @JsonValue('pet_stores_grooming')
  petStoresGrooming,
  @JsonValue('kids_family_activities')
  kidsFamilyActivities,

  // Travel & Learning
  @JsonValue('travel_tourism')
  travelTourism,
  @JsonValue('flights_hotels')
  flightsHotels,
  @JsonValue('car_rentals')
  carRentals,
  @JsonValue('education_courses')
  educationCourses,
  @JsonValue('workshops_classes')
  workshopsClasses,
  @JsonValue('online_learning')
  onlineLearning,

  // Financial
  @JsonValue('finance_banking')
  financeBanking,
  @JsonValue('credit_cards')
  creditCards,
  @JsonValue('loans_insurance')
  loansInsurance,
  @JsonValue('subscription_services')
  subscriptionServices,
  @JsonValue('streaming_services')
  streamingServices,
  @JsonValue('gym_subscriptions')
  gymSubscriptions,
  @JsonValue('app_subscriptions')
  appSubscriptions,
  @JsonValue('magazine_subscriptions')
  magazineSubscriptions,
}

@JsonSerializable()
class NotificationSettings {
  final bool flashSaleAlerts;
  final bool wishlistMatches;
  final bool brandFollowUpdates;
  final bool endingSoonAlerts;
  final bool weeklyDigest;
  final bool marketingEmails;
  final List<String> preferredTimes;

  const NotificationSettings({
    this.flashSaleAlerts = true,
    this.wishlistMatches = true,
    this.brandFollowUpdates = true,
    this.endingSoonAlerts = true,
    this.weeklyDigest = false,
    this.marketingEmails = false,
    this.preferredTimes = const ['09:00', '18:00'],
  });

  factory NotificationSettings.fromJson(Map<String, dynamic> json) =>
      _$NotificationSettingsFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationSettingsToJson(this);
}

@JsonSerializable()
class PrivacySettings {
  final bool shareLocation;
  final bool shareActivity;
  final bool personalizedAds;
  final bool dataCollection;
  final bool thirdPartySharing;

  const PrivacySettings({
    this.shareLocation = false,
    this.shareActivity = false,
    this.personalizedAds = true,
    this.dataCollection = true,
    this.thirdPartySharing = false,
  });

  factory PrivacySettings.fromJson(Map<String, dynamic> json) =>
      _$PrivacySettingsFromJson(json);

  Map<String, dynamic> toJson() => _$PrivacySettingsToJson(this);
}