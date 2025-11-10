import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_profile.dart';
import '../services/auth_service.dart';

class UserProfileProvider with ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final AuthService _authService = AuthService();

  UserProfile? _userProfile;
  bool _isLoading = false;
  String? _error;

  UserProfile? get userProfile => _userProfile;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadUserProfile(String userId) async {
    try {
      _setLoading(true);
      _clearError();

      _userProfile = await _authService.getUserProfile(userId);
      notifyListeners();
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  Future<void> updateUserProfile(UserProfile profile) async {
    try {
      _setLoading(true);
      _clearError();

      await _authService.updateUserProfileInFirestore(profile);
      _userProfile = profile;
      notifyListeners();
    } catch (e) {
      _setError(e.toString());
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> updateInterests(List<InterestCategory> interests) async {
    if (_userProfile == null) return;

    try {
      _setLoading(true);
      _clearError();

      final updatedProfile = _userProfile!.copyWith(
        interests: interests,
        updatedAt: DateTime.now(),
      );

      await updateUserProfile(updatedProfile);
    } catch (e) {
      _setError(e.toString());
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> updateGender(Gender gender) async {
    if (_userProfile == null) return;

    try {
      _setLoading(true);
      _clearError();

      final updatedProfile = _userProfile!.copyWith(
        gender: gender,
        updatedAt: DateTime.now(),
      );

      await updateUserProfile(updatedProfile);
    } catch (e) {
      _setError(e.toString());
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> updateLocation({String? city, bool? locationEnabled}) async {
    if (_userProfile == null) return;

    try {
      _setLoading(true);
      _clearError();

      final updatedProfile = _userProfile!.copyWith(
        city: city ?? _userProfile!.city,
        locationEnabled: locationEnabled ?? _userProfile!.locationEnabled,
        updatedAt: DateTime.now(),
      );

      await updateUserProfile(updatedProfile);
    } catch (e) {
      _setError(e.toString());
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> updateNotificationSettings(NotificationSettings settings) async {
    if (_userProfile == null) return;

    try {
      _setLoading(true);
      _clearError();

      final updatedProfile = _userProfile!.copyWith(
        notificationSettings: settings,
        updatedAt: DateTime.now(),
      );

      await updateUserProfile(updatedProfile);
    } catch (e) {
      _setError(e.toString());
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> updatePrivacySettings(PrivacySettings settings) async {
    if (_userProfile == null) return;

    try {
      _setLoading(true);
      _clearError();

      final updatedProfile = _userProfile!.copyWith(
        privacySettings: settings,
        updatedAt: DateTime.now(),
      );

      await updateUserProfile(updatedProfile);
    } catch (e) {
      _setError(e.toString());
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> completeProfileSetup({
    required Gender gender,
    required List<InterestCategory> interests,
    String? city,
    bool locationEnabled = false,
  }) async {
    try {
      _setLoading(true);
      _clearError();

      // If profile is not loaded, try to load it from the current user
      if (_userProfile == null) {
        final currentUser = _authService.currentUser;
        if (currentUser == null) {
          throw Exception('No user is currently signed in');
        }

        _userProfile = await _authService.getUserProfile(currentUser.uid);

        if (_userProfile == null) {
          throw Exception('Failed to load user profile');
        }
      }

      final updatedProfile = _userProfile!.copyWith(
        gender: gender,
        interests: interests,
        city: city,
        locationEnabled: locationEnabled,
        updatedAt: DateTime.now(),
      );

      await updateUserProfile(updatedProfile);
    } catch (e) {
      _setError(e.toString());
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _error = error;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
    notifyListeners();
  }

  void clearError() => _clearError();

  // Helper methods for interest categories
  static Map<String, List<InterestCategory>> getInterestsByCategory() {
    return {
      'Personal Care': [
        InterestCategory.haircutsBarbershops,
        InterestCategory.beautySalons,
        InterestCategory.nailManicure,
        InterestCategory.spasMassages,
        InterestCategory.skincareClinics,
      ],
      'Fitness': [
        InterestCategory.gymsFitness,
        InterestCategory.yogaPilates,
      ],
      'Fashion': [
        InterestCategory.clothingMens,
        InterestCategory.clothingWomens,
        InterestCategory.clothingUnisex,
        InterestCategory.clothingStreetwear,
        InterestCategory.clothingLuxury,
        InterestCategory.clothingBudget,
        InterestCategory.shoesSneakers,
        InterestCategory.shoesFormal,
        InterestCategory.shoesSports,
        InterestCategory.shoesLuxury,
        InterestCategory.accessoriesJewelry,
      ],
      'Food & Dining': [
        InterestCategory.restaurantsFastFood,
        InterestCategory.restaurantsCasual,
        InterestCategory.restaurantsFineDining,
        InterestCategory.restaurantsTakeaway,
        InterestCategory.restaurantsBuffets,
        InterestCategory.cafessCoffee,
        InterestCategory.dessertIceCream,
      ],
      'Entertainment': [
        InterestCategory.nightlifeBars,
        InterestCategory.nightlifeClubs,
        InterestCategory.nightlifeLounges,
        InterestCategory.eventsConcerts,
        InterestCategory.eventsFestivals,
        InterestCategory.eventsTheatre,
        InterestCategory.eventsSports,
        InterestCategory.gamingEsports,
      ],
      'Shopping': [
        InterestCategory.electronicsTech,
        InterestCategory.grocerySupermarkets,
        InterestCategory.healthFood,
        InterestCategory.pharmaciesWellness,
        InterestCategory.bookstoresStationery,
      ],
      'Services': [
        InterestCategory.mobileGadgetRepairs,
        InterestCategory.carWashAuto,
        InterestCategory.tailorsDryCleaning,
        InterestCategory.shoeRepairs,
        InterestCategory.keyCutting,
      ],
      'Lifestyle': [
        InterestCategory.homeDecorFurniture,
        InterestCategory.floristsGifts,
        InterestCategory.petStoresGrooming,
        InterestCategory.kidsFamilyActivities,
      ],
      'Travel & Learning': [
        InterestCategory.travelTourism,
        InterestCategory.flightsHotels,
        InterestCategory.carRentals,
        InterestCategory.educationCourses,
        InterestCategory.workshopsClasses,
        InterestCategory.onlineLearning,
      ],
      'Financial': [
        InterestCategory.financeBanking,
        InterestCategory.creditCards,
        InterestCategory.loansInsurance,
        InterestCategory.subscriptionServices,
        InterestCategory.streamingServices,
        InterestCategory.gymSubscriptions,
        InterestCategory.appSubscriptions,
        InterestCategory.magazineSubscriptions,
      ],
    };
  }

  static String getInterestDisplayName(InterestCategory interest) {
    switch (interest) {
      case InterestCategory.haircutsBarbershops:
        return 'Haircuts & Barbershops';
      case InterestCategory.beautySalons:
        return 'Beauty Salons';
      case InterestCategory.nailManicure:
        return 'Nail & Manicure Services';
      case InterestCategory.spasMassages:
        return 'Spas & Massages';
      case InterestCategory.skincareClinics:
        return 'Skincare Clinics';
      case InterestCategory.gymsFitness:
        return 'Gyms & Fitness Studios';
      case InterestCategory.yogaPilates:
        return 'Yoga & Pilates Classes';
      case InterestCategory.clothingMens:
        return "Men's Clothing";
      case InterestCategory.clothingWomens:
        return "Women's Clothing";
      case InterestCategory.clothingUnisex:
        return 'Unisex Clothing';
      case InterestCategory.clothingStreetwear:
        return 'Streetwear';
      case InterestCategory.clothingLuxury:
        return 'Luxury Clothing';
      case InterestCategory.clothingBudget:
        return 'Budget Clothing';
      case InterestCategory.shoesSneakers:
        return 'Sneakers';
      case InterestCategory.shoesFormal:
        return 'Formal Shoes';
      case InterestCategory.shoesSports:
        return 'Sports Shoes';
      case InterestCategory.shoesLuxury:
        return 'Luxury Shoes';
      case InterestCategory.accessoriesJewelry:
        return 'Accessories & Jewelry';
      case InterestCategory.restaurantsFastFood:
        return 'Fast Food';
      case InterestCategory.restaurantsCasual:
        return 'Casual Dining';
      case InterestCategory.restaurantsFineDining:
        return 'Fine Dining';
      case InterestCategory.restaurantsTakeaway:
        return 'Takeaway';
      case InterestCategory.restaurantsBuffets:
        return 'Buffets';
      case InterestCategory.cafessCoffee:
        return 'Cafés & Coffee Shops';
      case InterestCategory.dessertIceCream:
        return 'Dessert & Ice Cream';
      case InterestCategory.nightlifeBars:
        return 'Bars';
      case InterestCategory.nightlifeClubs:
        return 'Clubs';
      case InterestCategory.nightlifeLounges:
        return 'Lounges';
      case InterestCategory.eventsConcerts:
        return 'Concerts';
      case InterestCategory.eventsFestivals:
        return 'Festivals';
      case InterestCategory.eventsTheatre:
        return 'Theatre';
      case InterestCategory.eventsSports:
        return 'Sports Events';
      case InterestCategory.gamingEsports:
        return 'Gaming & E-Sports';
      case InterestCategory.electronicsTech:
        return 'Electronics & Tech';
      case InterestCategory.grocerySupermarkets:
        return 'Grocery & Supermarkets';
      case InterestCategory.healthFood:
        return 'Health Food Stores';
      case InterestCategory.pharmaciesWellness:
        return 'Pharmacies & Wellness';
      case InterestCategory.bookstoresStationery:
        return 'Bookstores & Stationery';
      case InterestCategory.mobileGadgetRepairs:
        return 'Mobile & Gadget Repairs';
      case InterestCategory.carWashAuto:
        return 'Car Wash & Auto Services';
      case InterestCategory.tailorsDryCleaning:
        return 'Tailors & Dry Cleaning';
      case InterestCategory.shoeRepairs:
        return 'Shoe Repairs';
      case InterestCategory.keyCutting:
        return 'Key Cutting';
      case InterestCategory.homeDecorFurniture:
        return 'Home Decor & Furniture';
      case InterestCategory.floristsGifts:
        return 'Florists & Gift Shops';
      case InterestCategory.petStoresGrooming:
        return 'Pet Stores & Grooming';
      case InterestCategory.kidsFamilyActivities:
        return 'Kids & Family Activities';
      case InterestCategory.travelTourism:
        return 'Travel & Tourism';
      case InterestCategory.flightsHotels:
        return 'Flights & Hotels';
      case InterestCategory.carRentals:
        return 'Car Rentals';
      case InterestCategory.educationCourses:
        return 'Education & Courses';
      case InterestCategory.workshopsClasses:
        return 'Workshops & Classes';
      case InterestCategory.onlineLearning:
        return 'Online Learning';
      case InterestCategory.financeBanking:
        return 'Finance & Banking';
      case InterestCategory.creditCards:
        return 'Credit Cards';
      case InterestCategory.loansInsurance:
        return 'Loans & Insurance';
      case InterestCategory.subscriptionServices:
        return 'Subscription Services';
      case InterestCategory.streamingServices:
        return 'Streaming Services';
      case InterestCategory.gymSubscriptions:
        return 'Gym Subscriptions';
      case InterestCategory.appSubscriptions:
        return 'App Subscriptions';
      case InterestCategory.magazineSubscriptions:
        return 'Magazine Subscriptions';
    }
  }
}