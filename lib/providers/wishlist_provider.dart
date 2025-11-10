import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/wishlist_item.dart';
import '../models/campaign.dart';

class WishlistProvider with ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  List<WishlistItem> _wishlistItems = [];
  bool _isLoading = false;
  String? _error;

  List<WishlistItem> get wishlistItems => _wishlistItems;
  bool get isLoading => _isLoading;
  String? get error => _error;
  int get itemCount => _wishlistItems.length;

  Future<void> loadWishlist(String userId) async {
    try {
      _setLoading(true);
      _clearError();

      final query = _firestore
          .collection('wishlist')
          .where('userId', isEqualTo: userId)
          .orderBy('addedAt', descending: true);

      final querySnapshot = await query.get();

      _wishlistItems = querySnapshot.docs
          .map((doc) => WishlistItem.fromJson({...doc.data(), 'id': doc.id}))
          .toList();

      notifyListeners();
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> addToWishlist(Campaign campaign, String userId) async {
    try {
      _setLoading(true);
      _clearError();

      // Check if item already exists
      final existingIndex = _wishlistItems.indexWhere(
        (item) => item.campaignId == campaign.id && item.userId == userId,
      );

      if (existingIndex != -1) {
        _setError('Item is already in your wishlist');
        return false;
      }

      final wishlistItem = WishlistItem.fromCampaign(campaign, userId);

      await _firestore.collection('wishlist').doc(wishlistItem.id).set(wishlistItem.toJson());

      _wishlistItems.insert(0, wishlistItem);
      notifyListeners();

      return true;
    } catch (e) {
      _setError(e.toString());
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> removeFromWishlist(String wishlistItemId) async {
    try {
      _setLoading(true);
      _clearError();

      await _firestore.collection('wishlist').doc(wishlistItemId).delete();

      _wishlistItems.removeWhere((item) => item.id == wishlistItemId);
      notifyListeners();

      return true;
    } catch (e) {
      _setError(e.toString());
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> toggleNotificationForItem(String wishlistItemId, bool notify) async {
    try {
      final index = _wishlistItems.indexWhere((item) => item.id == wishlistItemId);
      if (index == -1) return;

      await _firestore.collection('wishlist').doc(wishlistItemId).update({
        'notifyOnSale': notify,
      });

      _wishlistItems[index] = _wishlistItems[index].copyWith(notifyOnSale: notify);
      notifyListeners();
    } catch (e) {
      _setError(e.toString());
    }
  }

  bool isInWishlist(String campaignId, String userId) {
    return _wishlistItems.any(
      (item) => item.campaignId == campaignId && item.userId == userId,
    );
  }

  Future<void> updateWishlistItemPrices() async {
    try {
      for (final item in _wishlistItems) {
        // Check if the campaign still exists and get updated pricing
        final campaignDoc = await _firestore.collection('campaigns').doc(item.campaignId).get();

        if (campaignDoc.exists) {
          final campaignData = campaignDoc.data()!;
          final campaign = Campaign.fromJson({...campaignData, 'id': campaignDoc.id});

          if (campaign.isActive && !campaign.isOutOfStock) {
            // Update the wishlist item with current pricing
            final updatedItem = item.copyWith(
              currentPrice: campaign.salePrice,
              isAvailable: true,
            );

            await _firestore.collection('wishlist').doc(item.id).update({
              'currentPrice': campaign.salePrice,
              'isAvailable': true,
            });

            final index = _wishlistItems.indexWhere((w) => w.id == item.id);
            if (index != -1) {
              _wishlistItems[index] = updatedItem;
            }
          } else {
            // Mark as unavailable
            await _firestore.collection('wishlist').doc(item.id).update({
              'isAvailable': false,
            });

            final index = _wishlistItems.indexWhere((w) => w.id == item.id);
            if (index != -1) {
              _wishlistItems[index] = item.copyWith(isAvailable: false);
            }
          }
        } else {
          // Campaign no longer exists, mark as unavailable
          await _firestore.collection('wishlist').doc(item.id).update({
            'isAvailable': false,
          });

          final index = _wishlistItems.indexWhere((w) => w.id == item.id);
          if (index != -1) {
            _wishlistItems[index] = item.copyWith(isAvailable: false);
          }
        }
      }

      notifyListeners();
    } catch (e) {
      _setError(e.toString());
    }
  }

  List<WishlistItem> get availableItems =>
      _wishlistItems.where((item) => item.isAvailable).toList();

  List<WishlistItem> get itemsOnSale =>
      _wishlistItems.where((item) => item.isAvailable && item.isOnSale).toList();

  List<WishlistItem> get unavailableItems =>
      _wishlistItems.where((item) => !item.isAvailable).toList();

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

  void clearWishlist() {
    _wishlistItems.clear();
    notifyListeners();
  }
}