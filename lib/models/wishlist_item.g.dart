// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wishlist_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WishlistItem _$WishlistItemFromJson(Map<String, dynamic> json) => WishlistItem(
      id: json['id'] as String,
      userId: json['userId'] as String,
      campaignId: json['campaignId'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String,
      brandName: json['brandName'] as String,
      originalPrice: (json['originalPrice'] as num).toDouble(),
      currentPrice: (json['currentPrice'] as num?)?.toDouble(),
      categories: (json['categories'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      interests: (json['interests'] as List<dynamic>?)
              ?.map((e) => $enumDecode(_$InterestCategoryEnumMap, e))
              .toList() ??
          const [],
      isAvailable: json['isAvailable'] as bool? ?? true,
      notifyOnSale: json['notifyOnSale'] as bool? ?? true,
      addedAt: DateTime.parse(json['addedAt'] as String),
      lastNotified: json['lastNotified'] == null
          ? null
          : DateTime.parse(json['lastNotified'] as String),
    );

Map<String, dynamic> _$WishlistItemToJson(WishlistItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'campaignId': instance.campaignId,
      'title': instance.title,
      'description': instance.description,
      'imageUrl': instance.imageUrl,
      'brandName': instance.brandName,
      'originalPrice': instance.originalPrice,
      'currentPrice': instance.currentPrice,
      'categories': instance.categories,
      'interests': instance.interests
          .map((e) => _$InterestCategoryEnumMap[e]!)
          .toList(),
      'isAvailable': instance.isAvailable,
      'notifyOnSale': instance.notifyOnSale,
      'addedAt': instance.addedAt.toIso8601String(),
      'lastNotified': instance.lastNotified?.toIso8601String(),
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