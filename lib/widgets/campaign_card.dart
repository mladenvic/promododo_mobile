import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';
import '../models/campaign.dart';
import '../providers/wishlist_provider.dart';
import '../providers/auth_provider.dart';
import '../config/app_config.dart';
import '../utils/time_utils.dart';

class CampaignCard extends StatelessWidget {
  final Campaign campaign;
  final VoidCallback onTap;
  final bool showUrgency;
  final bool isCompact;

  const CampaignCard({
    super.key,
    required this.campaign,
    required this.onTap,
    this.showUrgency = false,
    this.isCompact = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConfig.radiusMD),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildImageSection(context),
            _buildContentSection(context),
          ],
        ),
      ),
    );
  }

  Widget _buildImageSection(BuildContext context) {
    return Stack(
      children: [
        // Main Image
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(AppConfig.radiusMD)),
          child: AspectRatio(
            aspectRatio: isCompact ? 16 / 9 : 4 / 3,
            child: CachedNetworkImage(
              imageUrl: campaign.imageUrl,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
                color: AppConfig.backgroundColor,
                child: const Center(
                  child: CircularProgressIndicator(),
                ),
              ),
              errorWidget: (context, url, error) => Container(
                color: AppConfig.backgroundColor,
                child: const Icon(
                  Icons.image_not_supported,
                  color: AppConfig.textLight,
                  size: 48,
                ),
              ),
            ),
          ),
        ),

        // Badge overlay
        if (campaign.badgeText.isNotEmpty)
          Positioned(
            top: AppConfig.paddingSM,
            left: AppConfig.paddingSM,
            child: _buildBadge(),
          ),

        // Wishlist button
        Positioned(
          top: AppConfig.paddingSM,
          right: AppConfig.paddingSM,
          child: _buildWishlistButton(context),
        ),

        // Urgency overlay
        if (showUrgency && campaign.isEndingSoon)
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _buildUrgencyOverlay(context),
          ),
      ],
    );
  }

  Widget _buildContentSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppConfig.paddingSM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Brand name
          Text(
            campaign.brandName,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppConfig.textSecondary,
              fontWeight: FontWeight.w500,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),

          const SizedBox(height: 2),

          // Campaign title
          Text(
            campaign.title,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: AppConfig.textPrimary,
            ),
            maxLines: isCompact ? 1 : 2,
            overflow: TextOverflow.ellipsis,
          ),

          const SizedBox(height: AppConfig.paddingSM),

          // Pricing
          _buildPricing(context),

          const SizedBox(height: AppConfig.paddingSM),

          // Time remaining (if ending soon)
          if (campaign.isEndingSoon && !isCompact)
            _buildTimeRemaining(context),

          // Availability
          if (!isCompact) _buildAvailability(context),
        ],
      ),
    );
  }

  Widget _buildBadge() {
    Color badgeColor;
    switch (campaign.urgencyLevel) {
      case UrgencyLevel.hot:
        badgeColor = AppConfig.errorColor;
        break;
      case UrgencyLevel.high:
        badgeColor = AppConfig.warningColor;
        break;
      default:
        badgeColor = campaign.isSponsored
            ? AppConfig.primaryColor
            : AppConfig.successColor;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConfig.paddingSM,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: badgeColor,
        borderRadius: BorderRadius.circular(AppConfig.radiusSM),
      ),
      child: Text(
        campaign.badgeText,
        style: const TextStyle(
          color: Colors.white,
          fontSize: AppConfig.fontSizeXS,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildWishlistButton(BuildContext context) {
    return Consumer2<WishlistProvider, AuthProvider>(
      builder: (context, wishlistProvider, authProvider, child) {
        final userId = authProvider.user?.uid;
        if (userId == null) return const SizedBox.shrink();

        final isInWishlist = wishlistProvider.isInWishlist(campaign.id, userId);

        return GestureDetector(
          onTap: () async {
            if (isInWishlist) {
              // Find and remove from wishlist
              final item = wishlistProvider.wishlistItems
                  .firstWhere((item) => item.campaignId == campaign.id);
              await wishlistProvider.removeFromWishlist(item.id);
            } else {
              await wishlistProvider.addToWishlist(campaign, userId);
            }
          },
          child: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.9),
              shape: BoxShape.circle,
            ),
            child: Icon(
              isInWishlist ? Icons.favorite : Icons.favorite_border,
              color: isInWishlist ? AppConfig.errorColor : AppConfig.textSecondary,
              size: 20,
            ),
          ),
        );
      },
    );
  }

  Widget _buildUrgencyOverlay(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.transparent,
            AppConfig.errorColor.withOpacity(0.8),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppConfig.radiusMD),
        ),
      ),
      padding: const EdgeInsets.all(AppConfig.paddingSM),
      child: Row(
        children: [
          const Icon(
            Icons.timer,
            color: Colors.white,
            size: 16,
          ),
          const SizedBox(width: 4),
          Text(
            TimeUtils.formatTimeRemaining(campaign.timeRemaining),
            style: const TextStyle(
              color: Colors.white,
              fontSize: AppConfig.fontSizeXS,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPricing(BuildContext context) {
    return Row(
      children: [
        // Sale price
        Text(
          'R${campaign.salePrice.toStringAsFixed(0)}',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: AppConfig.primaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(width: AppConfig.paddingSM),

        // Original price (crossed out)
        if (campaign.originalPrice > campaign.salePrice)
          Text(
            'R${campaign.originalPrice.toStringAsFixed(0)}',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppConfig.textSecondary,
              decoration: TextDecoration.lineThrough,
            ),
          ),

        const Spacer(),

        // Discount percentage
        if (campaign.discountPercentage > 0)
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 6,
              vertical: 2,
            ),
            decoration: BoxDecoration(
              color: AppConfig.successColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppConfig.radiusSM),
            ),
            child: Text(
              '-${campaign.discountPercentage.toInt()}%',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: AppConfig.successColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildTimeRemaining(BuildContext context) {
    if (!campaign.isEndingSoon) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConfig.paddingSM,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: AppConfig.warningColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppConfig.radiusSM),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.timer,
            size: 12,
            color: AppConfig.warningColor,
          ),
          const SizedBox(width: 4),
          Text(
            TimeUtils.formatTimeRemaining(campaign.timeRemaining),
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: AppConfig.warningColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvailability(BuildContext context) {
    final availabilityPercentage = campaign.availabilityPercentage;

    if (availabilityPercentage >= 50) return const SizedBox.shrink();

    String text;
    Color color;

    if (availabilityPercentage == 0) {
      text = 'Sold Out';
      color = AppConfig.errorColor;
    } else if (availabilityPercentage < 10) {
      text = 'Almost Gone!';
      color = AppConfig.errorColor;
    } else if (availabilityPercentage < 25) {
      text = 'Limited Stock';
      color = AppConfig.warningColor;
    } else {
      text = '${availabilityPercentage.toInt()}% left';
      color = AppConfig.warningColor;
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppConfig.paddingSM,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppConfig.radiusSM),
      ),
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: color,
          fontWeight: FontWeight.w600,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}