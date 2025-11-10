import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/campaign.dart';
import '../models/user_profile.dart';

class CampaignProvider with ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  List<Campaign> _campaigns = [];
  List<Campaign> _featuredCampaigns = [];
  List<Campaign> _sponsoredCampaigns = [];
  bool _isLoading = false;
  String? _error;
  bool _hasMoreCampaigns = true;
  DocumentSnapshot? _lastDocument;

  List<Campaign> get campaigns => _campaigns;
  List<Campaign> get featuredCampaigns => _featuredCampaigns;
  List<Campaign> get sponsoredCampaigns => _sponsoredCampaigns;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get hasMoreCampaigns => _hasMoreCampaigns;

  // Get active campaigns for the main feed
  List<Campaign> get activeCampaigns => _campaigns
      .where((campaign) => campaign.isActive && !campaign.isOutOfStock)
      .toList();

  // Get ending soon campaigns
  List<Campaign> get endingSoonCampaigns => _campaigns
      .where((campaign) => campaign.isActive && campaign.isEndingSoon)
      .toList();

  // Get new campaigns
  List<Campaign> get newCampaigns => _campaigns
      .where((campaign) => campaign.isActive && campaign.isNew)
      .toList();

  Future<void> loadCampaigns({
    bool refresh = false,
    List<InterestCategory>? userInterests,
    String? userCity,
  }) async {
    if (_isLoading) return;

    try {
      _setLoading(true);
      _clearError();

      if (refresh) {
        _campaigns.clear();
        _lastDocument = null;
        _hasMoreCampaigns = true;
      }

      Query query = _firestore
          .collection('campaigns')
          .where('status', isEqualTo: 'active')
          .where('endTime', isGreaterThan: DateTime.now())
          .orderBy('endTime')
          .orderBy('createdAt', descending: true)
          .limit(20);

      if (_lastDocument != null) {
        query = query.startAfterDocument(_lastDocument!);
      }

      final querySnapshot = await query.get();

      if (querySnapshot.docs.isEmpty) {
        _hasMoreCampaigns = false;
      } else {
        _lastDocument = querySnapshot.docs.last;

        final newCampaigns = querySnapshot.docs
            .map((doc) => Campaign.fromJson({...doc.data() as Map<String, dynamic>, 'id': doc.id}))
            .toList();

        // Filter campaigns based on user interests and location
        final filteredCampaigns = _filterCampaigns(newCampaigns, userInterests, userCity);

        _campaigns.addAll(filteredCampaigns);
      }

      notifyListeners();
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadFeaturedCampaigns({List<InterestCategory>? userInterests}) async {
    try {
      final query = _firestore
          .collection('campaigns')
          .where('status', isEqualTo: 'active')
          .where('isFeatured', isEqualTo: true)
          .where('endTime', isGreaterThan: DateTime.now())
          .orderBy('endTime')
          .orderBy('createdAt', descending: true)
          .limit(10);

      final querySnapshot = await query.get();

      _featuredCampaigns = querySnapshot.docs
          .map((doc) => Campaign.fromJson({...doc.data(), 'id': doc.id}))
          .toList();

      notifyListeners();
    } catch (e) {
      _setError(e.toString());
    }
  }

  Future<void> loadSponsoredCampaigns({List<InterestCategory>? userInterests}) async {
    try {
      final query = _firestore
          .collection('campaigns')
          .where('status', isEqualTo: 'active')
          .where('isSponsored', isEqualTo: true)
          .where('endTime', isGreaterThan: DateTime.now())
          .orderBy('endTime')
          .orderBy('createdAt', descending: true)
          .limit(5);

      final querySnapshot = await query.get();

      _sponsoredCampaigns = querySnapshot.docs
          .map((doc) => Campaign.fromJson({...doc.data(), 'id': doc.id}))
          .toList();

      notifyListeners();
    } catch (e) {
      _setError(e.toString());
    }
  }

  Future<Campaign?> getCampaignById(String campaignId) async {
    try {
      final doc = await _firestore.collection('campaigns').doc(campaignId).get();
      if (doc.exists) {
        return Campaign.fromJson({...doc.data()!, 'id': doc.id});
      }
      return null;
    } catch (e) {
      _setError(e.toString());
      return null;
    }
  }

  Future<List<Campaign>> searchCampaigns({
    required String query,
    List<InterestCategory>? interests,
    String? category,
  }) async {
    try {
      var firestoreQuery = _firestore
          .collection('campaigns')
          .where('status', isEqualTo: 'active')
          .where('endTime', isGreaterThan: DateTime.now());

      if (category != null) {
        firestoreQuery = firestoreQuery.where('categories', arrayContains: category);
      }

      final querySnapshot = await firestoreQuery.get();

      final campaigns = querySnapshot.docs
          .map((doc) => Campaign.fromJson({...doc.data(), 'id': doc.id}))
          .where((campaign) {
            final searchLower = query.toLowerCase();
            return campaign.title.toLowerCase().contains(searchLower) ||
                campaign.description.toLowerCase().contains(searchLower) ||
                campaign.brandName.toLowerCase().contains(searchLower);
          })
          .toList();

      return campaigns;
    } catch (e) {
      _setError(e.toString());
      return [];
    }
  }

  Future<List<Campaign>> getCampaignsByCategory(String category) async {
    try {
      final query = _firestore
          .collection('campaigns')
          .where('status', isEqualTo: 'active')
          .where('categories', arrayContains: category)
          .where('endTime', isGreaterThan: DateTime.now())
          .orderBy('endTime')
          .orderBy('createdAt', descending: true)
          .limit(20);

      final querySnapshot = await query.get();

      return querySnapshot.docs
          .map((doc) => Campaign.fromJson({...doc.data(), 'id': doc.id}))
          .toList();
    } catch (e) {
      _setError(e.toString());
      return [];
    }
  }

  Future<List<Campaign>> getCampaignsByBrand(String brandName) async {
    try {
      final query = _firestore
          .collection('campaigns')
          .where('status', isEqualTo: 'active')
          .where('brandName', isEqualTo: brandName)
          .where('endTime', isGreaterThan: DateTime.now())
          .orderBy('endTime')
          .orderBy('createdAt', descending: true)
          .limit(20);

      final querySnapshot = await query.get();

      return querySnapshot.docs
          .map((doc) => Campaign.fromJson({...doc.data(), 'id': doc.id}))
          .toList();
    } catch (e) {
      _setError(e.toString());
      return [];
    }
  }

  List<Campaign> _filterCampaigns(
    List<Campaign> campaigns,
    List<InterestCategory>? userInterests,
    String? userCity,
  ) {
    return campaigns.where((campaign) {
      // Location filtering
      if (userCity != null && campaign.locationInfo != null) {
        if (campaign.locationInfo!.isLocationSpecific &&
            campaign.locationInfo!.city != null &&
            campaign.locationInfo!.city!.toLowerCase() != userCity.toLowerCase()) {
          return false;
        }
      }

      // Interest filtering - if user has interests, prioritize matching campaigns
      if (userInterests != null && userInterests.isNotEmpty) {
        final hasMatchingInterest = campaign.targetInterests
            .any((interest) => userInterests.contains(interest));

        // Include sponsored and featured campaigns regardless of interests
        if (campaign.isSponsored || campaign.isFeatured) {
          return true;
        }

        // For regular campaigns, prefer those matching user interests
        return hasMatchingInterest;
      }

      return true;
    }).toList();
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
  }

  void clearError() => _clearError();

  void clearCampaigns() {
    _campaigns.clear();
    _featuredCampaigns.clear();
    _sponsoredCampaigns.clear();
    _lastDocument = null;
    _hasMoreCampaigns = true;
    notifyListeners();
  }
}