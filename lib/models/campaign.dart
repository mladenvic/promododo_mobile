import 'package:json_annotation/json_annotation.dart';
import 'user_profile.dart';

part 'campaign.g.dart';

@JsonSerializable()
class Campaign {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final List<String> galleryImages;
  final String brandName;
  final String brandLogo;
  final CampaignType type;
  final CampaignStatus status;
  final UrgencyLevel urgencyLevel;
  final double originalPrice;
  final double salePrice;
  final double discountPercentage;
  final DateTime startTime;
  final DateTime endTime;
  final int totalQuantity;
  final int remainingQuantity;
  final List<String> categories;
  final List<InterestCategory> targetInterests;
  final String? affiliateUrl;
  final String? retailerName;
  final LocationInfo? locationInfo;
  final bool isSponsored;
  final bool isFeatured;
  final Map<String, dynamic> metadata;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Campaign({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    this.galleryImages = const [],
    required this.brandName,
    required this.brandLogo,
    required this.type,
    required this.status,
    required this.urgencyLevel,
    required this.originalPrice,
    required this.salePrice,
    required this.discountPercentage,
    required this.startTime,
    required this.endTime,
    required this.totalQuantity,
    required this.remainingQuantity,
    this.categories = const [],
    this.targetInterests = const [],
    this.affiliateUrl,
    this.retailerName,
    this.locationInfo,
    this.isSponsored = false,
    this.isFeatured = false,
    this.metadata = const {},
    required this.createdAt,
    required this.updatedAt,
  });

  factory Campaign.fromJson(Map<String, dynamic> json) =>
      _$CampaignFromJson(json);

  Map<String, dynamic> toJson() => _$CampaignToJson(this);

  bool get isActive => status == CampaignStatus.active;
  bool get isExpired => DateTime.now().isAfter(endTime);
  bool get isEndingSoon => endTime.difference(DateTime.now()).inHours <= 24;
  bool get isNew => DateTime.now().difference(createdAt).inDays <= 3;
  bool get isOutOfStock => remainingQuantity <= 0;
  double get availabilityPercentage =>
      totalQuantity > 0 ? (remainingQuantity / totalQuantity) * 100 : 0;

  Duration get timeRemaining => endTime.difference(DateTime.now());

  String get badgeText {
    if (isNew) return 'New';
    if (isEndingSoon) return 'Ending Soon';
    if (urgencyLevel == UrgencyLevel.hot) return 'Hot Deal';
    if (isSponsored) return 'Sponsored';
    if (isFeatured) return 'Featured';
    return '';
  }
}

@JsonSerializable()
class LocationInfo {
  final String country;
  final String? city;
  final String? region;
  final double? latitude;
  final double? longitude;
  final double? radiusKm;
  final bool isLocationSpecific;

  const LocationInfo({
    required this.country,
    this.city,
    this.region,
    this.latitude,
    this.longitude,
    this.radiusKm,
    this.isLocationSpecific = false,
  });

  factory LocationInfo.fromJson(Map<String, dynamic> json) =>
      _$LocationInfoFromJson(json);

  Map<String, dynamic> toJson() => _$LocationInfoToJson(this);
}

enum CampaignType {
  @JsonValue('flash_sale')
  flashSale,
  @JsonValue('limited_time')
  limitedTime,
  @JsonValue('clearance')
  clearance,
  @JsonValue('bundle_deal')
  bundleDeal,
  @JsonValue('early_access')
  earlyAccess,
  @JsonValue('member_exclusive')
  memberExclusive,
  @JsonValue('affiliate')
  affiliate,
  @JsonValue('sponsored')
  sponsored,
}

enum CampaignStatus {
  @JsonValue('draft')
  draft,
  @JsonValue('scheduled')
  scheduled,
  @JsonValue('active')
  active,
  @JsonValue('paused')
  paused,
  @JsonValue('ended')
  ended,
  @JsonValue('cancelled')
  cancelled,
}

enum UrgencyLevel {
  @JsonValue('low')
  low,
  @JsonValue('medium')
  medium,
  @JsonValue('high')
  high,
  @JsonValue('hot')
  hot,
  @JsonValue('critical')
  critical,
}