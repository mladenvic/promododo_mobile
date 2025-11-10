import 'package:json_annotation/json_annotation.dart';
import 'campaign.dart';
import 'user_profile.dart';

part 'wishlist_item.g.dart';

@JsonSerializable()
class WishlistItem {
  final String id;
  final String userId;
  final String campaignId;
  final String title;
  final String description;
  final String imageUrl;
  final String brandName;
  final double originalPrice;
  final double? currentPrice;
  final List<String> categories;
  final List<InterestCategory> interests;
  final bool isAvailable;
  final bool notifyOnSale;
  final DateTime addedAt;
  final DateTime? lastNotified;

  const WishlistItem({
    required this.id,
    required this.userId,
    required this.campaignId,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.brandName,
    required this.originalPrice,
    this.currentPrice,
    this.categories = const [],
    this.interests = const [],
    this.isAvailable = true,
    this.notifyOnSale = true,
    required this.addedAt,
    this.lastNotified,
  });

  factory WishlistItem.fromJson(Map<String, dynamic> json) =>
      _$WishlistItemFromJson(json);

  Map<String, dynamic> toJson() => _$WishlistItemToJson(this);

  factory WishlistItem.fromCampaign(Campaign campaign, String userId) {
    return WishlistItem(
      id: '${userId}_${campaign.id}',
      userId: userId,
      campaignId: campaign.id,
      title: campaign.title,
      description: campaign.description,
      imageUrl: campaign.imageUrl,
      brandName: campaign.brandName,
      originalPrice: campaign.originalPrice,
      currentPrice: campaign.salePrice,
      categories: campaign.categories,
      interests: campaign.targetInterests,
      isAvailable: campaign.isActive && !campaign.isOutOfStock,
      addedAt: DateTime.now(),
    );
  }

  bool get isOnSale => currentPrice != null && currentPrice! < originalPrice;
  double? get discountPercentage {
    if (currentPrice == null) return null;
    return ((originalPrice - currentPrice!) / originalPrice) * 100;
  }

  WishlistItem copyWith({
    String? id,
    String? userId,
    String? campaignId,
    String? title,
    String? description,
    String? imageUrl,
    String? brandName,
    double? originalPrice,
    double? currentPrice,
    List<String>? categories,
    List<InterestCategory>? interests,
    bool? isAvailable,
    bool? notifyOnSale,
    DateTime? addedAt,
    DateTime? lastNotified,
  }) {
    return WishlistItem(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      campaignId: campaignId ?? this.campaignId,
      title: title ?? this.title,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      brandName: brandName ?? this.brandName,
      originalPrice: originalPrice ?? this.originalPrice,
      currentPrice: currentPrice ?? this.currentPrice,
      categories: categories ?? this.categories,
      interests: interests ?? this.interests,
      isAvailable: isAvailable ?? this.isAvailable,
      notifyOnSale: notifyOnSale ?? this.notifyOnSale,
      addedAt: addedAt ?? this.addedAt,
      lastNotified: lastNotified ?? this.lastNotified,
    );
  }
}