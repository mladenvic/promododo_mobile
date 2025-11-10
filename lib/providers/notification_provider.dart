import 'package:flutter/material.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../utils/notification_handler.dart';

class NotificationProvider with ChangeNotifier {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final NotificationHandler _notificationHandler = NotificationHandler();

  bool _isInitialized = false;
  String? _fcmToken;
  bool _permissionGranted = false;

  bool get isInitialized => _isInitialized;
  String? get fcmToken => _fcmToken;
  bool get permissionGranted => _permissionGranted;

  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      await _notificationHandler.initialize();
      await _requestPermissions();
      await _getToken();
      _setupMessageHandlers();

      _isInitialized = true;
      notifyListeners();
    } catch (e) {
      debugPrint('Failed to initialize notifications: $e');
    }
  }

  Future<void> _requestPermissions() async {
    final settings = await _messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    _permissionGranted = settings.authorizationStatus == AuthorizationStatus.authorized ||
        settings.authorizationStatus == AuthorizationStatus.provisional;

    notifyListeners();
  }

  Future<void> _getToken() async {
    try {
      _fcmToken = await _messaging.getToken();
      notifyListeners();
    } catch (e) {
      debugPrint('Failed to get FCM token: $e');
    }
  }

  void _setupMessageHandlers() {
    // Handle messages when app is in foreground
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      _notificationHandler.showNotification(message);
    });

    // Handle notification taps when app is in background
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      _handleNotificationTap(message);
    });

    // Handle notification taps when app is terminated
    _messaging.getInitialMessage().then((RemoteMessage? message) {
      if (message != null) {
        _handleNotificationTap(message);
      }
    });
  }

  void _handleNotificationTap(RemoteMessage message) {
    // Handle navigation based on notification data
    final data = message.data;
    final type = data['type'];

    switch (type) {
      case 'flash_sale':
        // Navigate to specific campaign
        final campaignId = data['campaignId'];
        if (campaignId != null) {
          // TODO: Navigate to campaign detail screen
        }
        break;
      case 'wishlist_match':
        // Navigate to wishlist
        // TODO: Navigate to wishlist screen
        break;
      case 'ending_soon':
        // Navigate to ending soon campaigns
        // TODO: Navigate to ending soon screen
        break;
      default:
        // Navigate to home
        break;
    }
  }

  Future<void> subscribeToUserTopics(String userId, List<String> interests) async {
    if (!_permissionGranted || _fcmToken == null) return;

    try {
      // Subscribe to user-specific topic
      await _messaging.subscribeToTopic('user_$userId');

      // Subscribe to interest-based topics
      for (final interest in interests) {
        await _messaging.subscribeToTopic('interest_$interest');
      }

      // Subscribe to general topics
      await _messaging.subscribeToTopic('flash_sales');
      await _messaging.subscribeToTopic('featured_deals');

      // Store FCM token in Firestore for targeted messaging
      await _firestore.collection('user_tokens').doc(userId).set({
        'fcmToken': _fcmToken,
        'interests': interests,
        'lastUpdated': DateTime.now(),
      }, SetOptions(merge: true));
    } catch (e) {
      debugPrint('Failed to subscribe to topics: $e');
    }
  }

  Future<void> unsubscribeFromUserTopics(String userId, List<String> interests) async {
    try {
      // Unsubscribe from user-specific topic
      await _messaging.unsubscribeFromTopic('user_$userId');

      // Unsubscribe from interest-based topics
      for (final interest in interests) {
        await _messaging.unsubscribeFromTopic('interest_$interest');
      }

      // Remove FCM token from Firestore
      await _firestore.collection('user_tokens').doc(userId).delete();
    } catch (e) {
      debugPrint('Failed to unsubscribe from topics: $e');
    }
  }

  Future<void> updateInterestSubscriptions(
    String userId,
    List<String> oldInterests,
    List<String> newInterests,
  ) async {
    try {
      // Unsubscribe from old interests
      for (final interest in oldInterests) {
        if (!newInterests.contains(interest)) {
          await _messaging.unsubscribeFromTopic('interest_$interest');
        }
      }

      // Subscribe to new interests
      for (final interest in newInterests) {
        if (!oldInterests.contains(interest)) {
          await _messaging.subscribeToTopic('interest_$interest');
        }
      }

      // Update Firestore record
      await _firestore.collection('user_tokens').doc(userId).update({
        'interests': newInterests,
        'lastUpdated': DateTime.now(),
      });
    } catch (e) {
      debugPrint('Failed to update interest subscriptions: $e');
    }
  }

  Future<void> sendWishlistNotification({
    required String userId,
    required String campaignId,
    required String campaignTitle,
    required double discountPercentage,
    required Duration timeRemaining,
  }) async {
    try {
      // This would typically be done from the backend
      // Here we simulate by creating a local notification
      await _notificationHandler.showLocalNotification(
        title: 'Wishlist Item on Sale! 🔥',
        body: '$campaignTitle is now ${discountPercentage.toInt()}% off! Sale ends in ${timeRemaining.inHours}h ${timeRemaining.inMinutes % 60}m',
        payload: {
          'type': 'wishlist_match',
          'campaignId': campaignId,
        },
      );
    } catch (e) {
      debugPrint('Failed to send wishlist notification: $e');
    }
  }

  Future<void> sendFlashSaleNotification({
    required String title,
    required String body,
    required Map<String, String> data,
  }) async {
    try {
      await _notificationHandler.showLocalNotification(
        title: title,
        body: body,
        payload: data,
      );
    } catch (e) {
      debugPrint('Failed to send flash sale notification: $e');
    }
  }

  Future<void> scheduleEndingSoonNotification({
    required String campaignId,
    required String campaignTitle,
    required DateTime endTime,
  }) async {
    try {
      final notificationTime = endTime.subtract(const Duration(hours: 1));

      if (notificationTime.isAfter(DateTime.now())) {
        await _notificationHandler.scheduleNotification(
          id: campaignId.hashCode,
          title: 'Sale Ending Soon! ⏰',
          body: '$campaignTitle sale ends in 1 hour!',
          scheduledTime: notificationTime,
          payload: {
            'type': 'ending_soon',
            'campaignId': campaignId,
          },
        );
      }
    } catch (e) {
      debugPrint('Failed to schedule ending soon notification: $e');
    }
  }

  Future<void> cancelScheduledNotifications() async {
    try {
      await _notificationHandler.cancelAllNotifications();
    } catch (e) {
      debugPrint('Failed to cancel scheduled notifications: $e');
    }
  }
}