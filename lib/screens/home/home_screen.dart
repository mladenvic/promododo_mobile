import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import '../../providers/auth_provider.dart';
import '../../providers/campaign_provider.dart';
import '../../providers/wishlist_provider.dart';
import '../../models/campaign.dart';
import '../../config/app_config.dart';
import '../../widgets/campaign_card.dart';
import '../../widgets/section_header.dart';
import '../../widgets/loading_shimmer.dart';
import '../../widgets/error_widget.dart';
import '../campaign/campaign_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with AutomaticKeepAliveClientMixin {
  final ScrollController _scrollController = ScrollController();
  bool _isLoadingMore = false;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
      _loadMoreCampaigns();
    }
  }

  Future<void> _loadMoreCampaigns() async {
    if (_isLoadingMore) return;

    setState(() => _isLoadingMore = true);

    final campaignProvider = context.read<CampaignProvider>();
    final authProvider = context.read<AuthProvider>();
    final userProfile = authProvider.userProfile;

    if (campaignProvider.hasMoreCampaigns) {
      await campaignProvider.loadCampaigns(
        userInterests: userProfile?.interests,
        userCity: userProfile?.city,
      );
    }

    setState(() => _isLoadingMore = false);
  }

  Future<void> _onRefresh() async {
    final campaignProvider = context.read<CampaignProvider>();
    final authProvider = context.read<AuthProvider>();
    final userProfile = authProvider.userProfile;

    await Future.wait([
      campaignProvider.loadCampaigns(
        refresh: true,
        userInterests: userProfile?.interests,
        userCity: userProfile?.city,
      ),
      campaignProvider.loadFeaturedCampaigns(
        userInterests: userProfile?.interests,
      ),
      campaignProvider.loadSponsoredCampaigns(
        userInterests: userProfile?.interests,
      ),
    ]);
  }

  void _navigateToCampaign(Campaign campaign) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CampaignDetailScreen(campaign: campaign),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return Scaffold(
      backgroundColor: AppConfig.backgroundColor,
      body: Consumer2<CampaignProvider, AuthProvider>(
        builder: (context, campaignProvider, authProvider, child) {
          final userProfile = authProvider.userProfile;

          return RefreshIndicator(
            onRefresh: _onRefresh,
            color: AppConfig.primaryColor,
            child: CustomScrollView(
              controller: _scrollController,
              slivers: [
                _buildAppBar(userProfile?.displayName ?? 'Welcome'),
                if (campaignProvider.isLoading && campaignProvider.campaigns.isEmpty)
                  const SliverToBoxAdapter(child: LoadingShimmer())
                else if (campaignProvider.error != null)
                  SliverToBoxAdapter(
                    child: CustomErrorWidget(
                      message: campaignProvider.error!,
                      onRetry: _onRefresh,
                    ),
                  )
                else ...[
                  _buildSponsoredSection(campaignProvider.sponsoredCampaigns),
                  _buildFeaturedSection(campaignProvider.featuredCampaigns),
                  _buildEndingSoonSection(campaignProvider.endingSoonCampaigns),
                  _buildNewSection(campaignProvider.newCampaigns),
                  _buildAllCampaignsSection(campaignProvider.activeCampaigns),
                  if (_isLoadingMore)
                    const SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.all(AppConfig.paddingLG),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                    ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildAppBar(String userName) {
    return SliverAppBar(
      expandedHeight: 120,
      floating: false,
      pinned: true,
      backgroundColor: AppConfig.primaryColor,
      flexibleSpace: FlexibleSpaceBar(
        title: Text(
          'Promo Dodo',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        background: Container(
          decoration: const BoxDecoration(
            gradient: AppConfig.primaryGradient,
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(AppConfig.paddingLG),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    'Hello, $userName! 👋',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: AppConfig.paddingSM),
                  Text(
                    'Discover exclusive deals & flash sales',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      actions: [
        Consumer<WishlistProvider>(
          builder: (context, wishlistProvider, child) {
            return Stack(
              children: [
                IconButton(
                  icon: const Icon(Icons.favorite, color: Colors.white),
                  onPressed: () {
                    // Navigate to wishlist
                    DefaultTabController.of(context).animateTo(2);
                  },
                ),
                if (wishlistProvider.itemCount > 0)
                  Positioned(
                    right: 8,
                    top: 8,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: const BoxDecoration(
                        color: AppConfig.errorColor,
                        shape: BoxShape.circle,
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 16,
                        minHeight: 16,
                      ),
                      child: Text(
                        '${wishlistProvider.itemCount}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildSponsoredSection(List<Campaign> campaigns) {
    if (campaigns.isEmpty) return const SliverToBoxAdapter(child: SizedBox.shrink());

    return SliverToBoxAdapter(
      child: Column(
        children: [
          SectionHeader(
            title: 'Sponsored',
            subtitle: 'Featured promotions',
            icon: Icons.star,
            onSeeAll: () {
              // Navigate to sponsored campaigns
            },
          ),
          SizedBox(
            height: 280,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppConfig.paddingMD),
              itemCount: campaigns.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: AppConfig.paddingMD),
                  child: SizedBox(
                    width: 200,
                    child: CampaignCard(
                      campaign: campaigns[index],
                      onTap: () => _navigateToCampaign(campaigns[index]),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturedSection(List<Campaign> campaigns) {
    if (campaigns.isEmpty) return const SliverToBoxAdapter(child: SizedBox.shrink());

    return SliverToBoxAdapter(
      child: Column(
        children: [
          SectionHeader(
            title: 'Featured Deals',
            subtitle: 'Hand-picked for you',
            icon: Icons.local_fire_department,
            onSeeAll: () {
              // Navigate to featured campaigns
            },
          ),
          SizedBox(
            height: 280,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppConfig.paddingMD),
              itemCount: campaigns.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: AppConfig.paddingMD),
                  child: SizedBox(
                    width: 200,
                    child: CampaignCard(
                      campaign: campaigns[index],
                      onTap: () => _navigateToCampaign(campaigns[index]),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEndingSoonSection(List<Campaign> campaigns) {
    if (campaigns.isEmpty) return const SliverToBoxAdapter(child: SizedBox.shrink());

    return SliverToBoxAdapter(
      child: Column(
        children: [
          SectionHeader(
            title: 'Ending Soon',
            subtitle: 'Last chance to save',
            icon: Icons.timer,
            color: AppConfig.warningColor,
            onSeeAll: () {
              // Navigate to ending soon campaigns
            },
          ),
          SizedBox(
            height: 280,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppConfig.paddingMD),
              itemCount: campaigns.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: AppConfig.paddingMD),
                  child: SizedBox(
                    width: 200,
                    child: CampaignCard(
                      campaign: campaigns[index],
                      onTap: () => _navigateToCampaign(campaigns[index]),
                      showUrgency: true,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNewSection(List<Campaign> campaigns) {
    if (campaigns.isEmpty) return const SliverToBoxAdapter(child: SizedBox.shrink());

    return SliverToBoxAdapter(
      child: Column(
        children: [
          SectionHeader(
            title: 'New Arrivals',
            subtitle: 'Fresh deals just for you',
            icon: Icons.new_releases,
            color: AppConfig.successColor,
            onSeeAll: () {
              // Navigate to new campaigns
            },
          ),
          SizedBox(
            height: 280,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppConfig.paddingMD),
              itemCount: campaigns.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: AppConfig.paddingMD),
                  child: SizedBox(
                    width: 200,
                    child: CampaignCard(
                      campaign: campaigns[index],
                      onTap: () => _navigateToCampaign(campaigns[index]),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAllCampaignsSection(List<Campaign> campaigns) {
    if (campaigns.isEmpty) return const SliverToBoxAdapter(child: SizedBox.shrink());

    return SliverToBoxAdapter(
      child: Column(
        children: [
          SectionHeader(
            title: 'All Deals',
            subtitle: '${campaigns.length} active campaigns',
            icon: Icons.grid_view,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppConfig.paddingMD),
            child: MasonryGridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: AppConfig.paddingSM,
              mainAxisSpacing: AppConfig.paddingSM,
              itemCount: campaigns.length,
              itemBuilder: (context, index) {
                return CampaignCard(
                  campaign: campaigns[index],
                  onTap: () => _navigateToCampaign(campaigns[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}