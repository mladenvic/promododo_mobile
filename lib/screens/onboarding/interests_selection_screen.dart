import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/user_profile_provider.dart';
import '../../providers/auth_provider.dart';
import '../../models/user_profile.dart';
import '../../config/app_config.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/loading_overlay.dart';
import '../app_wrapper.dart';

class InterestsSelectionScreen extends StatefulWidget {
  final Gender gender;
  final String? city;
  final bool locationEnabled;

  const InterestsSelectionScreen({
    super.key,
    required this.gender,
    this.city,
    required this.locationEnabled,
  });

  @override
  State<InterestsSelectionScreen> createState() => _InterestsSelectionScreenState();
}

class _InterestsSelectionScreenState extends State<InterestsSelectionScreen>
    with TickerProviderStateMixin {
  final Set<InterestCategory> _selectedInterests = {};
  final Map<String, bool> _expandedCategories = {};
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    final categories = UserProfileProvider.getInterestsByCategory();
    _tabController = TabController(length: categories.length, vsync: this);

    // Initialize all categories as collapsed
    for (final category in categories.keys) {
      _expandedCategories[category] = false;
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _completeSetup() async {
    if (_selectedInterests.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select at least one interest'),
          backgroundColor: AppConfig.errorColor,
        ),
      );
      return;
    }

    try {
      final profileProvider = context.read<UserProfileProvider>();
      final authProvider = context.read<AuthProvider>();

      print('DEBUG: Starting profile setup');
      print('DEBUG: Selected interests: ${_selectedInterests.length}');
      print('DEBUG: Gender: ${widget.gender}');

      await profileProvider.completeProfileSetup(
        gender: widget.gender,
        interests: _selectedInterests.toList(),
        city: widget.city,
        locationEnabled: widget.locationEnabled,
      );

      print('DEBUG: ProfileProvider updated, profile: ${profileProvider.userProfile}');
      print('DEBUG: ProfileProvider interests: ${profileProvider.userProfile?.interests.length}');
      print('DEBUG: ProfileProvider gender: ${profileProvider.userProfile?.gender}');

      // Update auth provider with the new profile so AppWrapper can react
      if (profileProvider.userProfile != null) {
        await authProvider.updateUserProfile(profileProvider.userProfile!);
        print('DEBUG: AuthProvider updated');
        print('DEBUG: AuthProvider profile: ${authProvider.userProfile}');
        print('DEBUG: AuthProvider interests: ${authProvider.userProfile?.interests.length}');
        print('DEBUG: AuthProvider gender: ${authProvider.userProfile?.gender}');
      } else {
        print('DEBUG: ProfileProvider userProfile is null!');
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Profile setup completed successfully!'),
            backgroundColor: AppConfig.successColor,
          ),
        );

        // Navigate back to root to let AppWrapper show MainNavigationScreen
        // Use pushAndRemoveUntil to clear the navigation stack
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (context) => const AppWrapper()),
          (route) => false,
        );
      }
    } catch (e) {
      print('DEBUG: Error during setup: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Setup failed: $e'),
            backgroundColor: AppConfig.errorColor,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final categories = UserProfileProvider.getInterestsByCategory();

    return Scaffold(
      backgroundColor: AppConfig.backgroundColor,
      body: Consumer<UserProfileProvider>(
        builder: (context, profileProvider, child) {
          return LoadingOverlay(
            isLoading: profileProvider.isLoading,
            child: SafeArea(
              child: Column(
                children: [
                  // Header
                  Container(
                    padding: const EdgeInsets.all(AppConfig.paddingLG),
                    child: Column(
                      children: [
                        // Progress Indicator
                        LinearProgressIndicator(
                          value: 1.0,
                          backgroundColor: AppConfig.textLight.withOpacity(0.3),
                          valueColor: const AlwaysStoppedAnimation<Color>(AppConfig.primaryColor),
                        ),

                        const SizedBox(height: AppConfig.paddingLG),

                        Text(
                          'Select Your Interests',
                          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppConfig.primaryColor,
                          ),
                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(height: AppConfig.paddingSM),

                        Text(
                          'Choose categories you\'re interested in to get personalized deals',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: AppConfig.textSecondary,
                          ),
                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(height: AppConfig.paddingMD),

                        // Selected Count
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppConfig.paddingMD,
                            vertical: AppConfig.paddingSM,
                          ),
                          decoration: BoxDecoration(
                            color: AppConfig.primaryColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(AppConfig.radiusSM),
                          ),
                          child: Text(
                            '${_selectedInterests.length} interests selected',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppConfig.primaryColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Tab Bar
                  Container(
                    color: AppConfig.surfaceColor,
                    child: TabBar(
                      controller: _tabController,
                      isScrollable: true,
                      labelColor: AppConfig.primaryColor,
                      unselectedLabelColor: AppConfig.textSecondary,
                      indicatorColor: AppConfig.primaryColor,
                      labelStyle: const TextStyle(
                        fontSize: AppConfig.fontSizeSM,
                        fontWeight: FontWeight.w600,
                      ),
                      tabs: categories.keys.map((category) {
                        return Tab(text: category);
                      }).toList(),
                    ),
                  ),

                  // Tab Content
                  Expanded(
                    child: TabBarView(
                      controller: _tabController,
                      children: categories.entries.map((entry) {
                        return _buildCategoryContent(entry.key, entry.value);
                      }).toList(),
                    ),
                  ),

                  // Bottom Section
                  Container(
                    padding: const EdgeInsets.all(AppConfig.paddingLG),
                    decoration: BoxDecoration(
                      color: AppConfig.surfaceColor,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 4,
                          offset: const Offset(0, -2),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (_selectedInterests.isNotEmpty)
                          Text(
                            'You can always change your interests later in settings',
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppConfig.textSecondary,
                            ),
                            textAlign: TextAlign.center,
                          ),

                        const SizedBox(height: AppConfig.paddingMD),

                        CustomButton(
                          text: 'Complete Setup',
                          onPressed: _completeSetup,
                          isLoading: profileProvider.isLoading,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCategoryContent(String category, List<InterestCategory> interests) {
    return Padding(
      padding: const EdgeInsets.all(AppConfig.paddingMD),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 3,
          crossAxisSpacing: AppConfig.paddingSM,
          mainAxisSpacing: AppConfig.paddingSM,
        ),
        itemCount: interests.length,
        itemBuilder: (context, index) {
          final interest = interests[index];
          final isSelected = _selectedInterests.contains(interest);
          final displayName = UserProfileProvider.getInterestDisplayName(interest);

          return GestureDetector(
            onTap: () {
              setState(() {
                if (isSelected) {
                  _selectedInterests.remove(interest);
                } else {
                  _selectedInterests.add(interest);
                }
              });
            },
            child: Container(
              padding: const EdgeInsets.all(AppConfig.paddingSM),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppConfig.primaryColor.withOpacity(0.1)
                    : AppConfig.surfaceColor,
                borderRadius: BorderRadius.circular(AppConfig.radiusMD),
                border: Border.all(
                  color: isSelected
                      ? AppConfig.primaryColor
                      : AppConfig.textLight.withOpacity(0.3),
                  width: isSelected ? 2 : 1,
                ),
              ),
              child: Row(
                children: [
                  if (isSelected)
                    Icon(
                      Icons.check_circle,
                      color: AppConfig.primaryColor,
                      size: 16,
                    )
                  else
                    Icon(
                      Icons.radio_button_unchecked,
                      color: AppConfig.textLight,
                      size: 16,
                    ),
                  const SizedBox(width: AppConfig.paddingSM),
                  Expanded(
                    child: Text(
                      displayName,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: isSelected ? AppConfig.primaryColor : AppConfig.textPrimary,
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}