import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/campaign_provider.dart';
import '../../providers/wishlist_provider.dart';
import '../../providers/notification_provider.dart';
import '../../config/app_config.dart';
import 'home_screen.dart';
import 'search_screen.dart';
import 'wishlist_screen.dart';
import 'profile_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;
  late PageController _pageController;

  final List<Widget> _screens = [
    const HomeScreen(),
    const SearchScreen(),
    const WishlistScreen(),
    const ProfileScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _initializeProviders();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _initializeProviders() async {
    final authProvider = context.read<AuthProvider>();
    final campaignProvider = context.read<CampaignProvider>();
    final wishlistProvider = context.read<WishlistProvider>();
    final notificationProvider = context.read<NotificationProvider>();

    final user = authProvider.user;
    final userProfile = authProvider.userProfile;

    if (user != null && userProfile != null) {
      // Initialize notifications
      await notificationProvider.initialize();

      if (notificationProvider.permissionGranted) {
        await notificationProvider.subscribeToUserTopics(
          user.uid,
          userProfile.interests.map((e) => e.toString()).toList(),
        );
      }

      // Load initial data
      await Future.wait([
        campaignProvider.loadCampaigns(
          refresh: true,
          userInterests: userProfile.interests,
          userCity: userProfile.city,
        ),
        campaignProvider.loadFeaturedCampaigns(
          userInterests: userProfile.interests,
        ),
        campaignProvider.loadSponsoredCampaigns(
          userInterests: userProfile.interests,
        ),
        wishlistProvider.loadWishlist(user.uid),
      ]);
    }
  }

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
    _pageController.animateToPage(
      index,
      duration: AppConfig.animationNormal,
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: _onTabTapped,
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppConfig.surfaceColor,
          selectedItemColor: AppConfig.primaryColor,
          unselectedItemColor: AppConfig.textSecondary,
          selectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: AppConfig.fontSizeXS,
          ),
          unselectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.normal,
            fontSize: AppConfig.fontSizeXS,
          ),
          items: [
            BottomNavigationBarItem(
              icon: _buildTabIcon(Icons.home_outlined, Icons.home, 0),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: _buildTabIcon(Icons.search_outlined, Icons.search, 1),
              label: 'Search',
            ),
            BottomNavigationBarItem(
              icon: _buildTabIcon(Icons.favorite_outline, Icons.favorite, 2),
              label: 'Wishlist',
            ),
            BottomNavigationBarItem(
              icon: _buildTabIcon(Icons.person_outline, Icons.person, 3),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabIcon(IconData outlined, IconData filled, int index) {
    final isSelected = _currentIndex == index;
    return AnimatedSwitcher(
      duration: AppConfig.animationFast,
      child: Icon(
        isSelected ? filled : outlined,
        key: ValueKey(isSelected),
      ),
    );
  }
}