import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/user_profile_provider.dart';
import '../../models/user_profile.dart';
import '../../config/app_config.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/loading_overlay.dart';
import 'interests_selection_screen.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  Gender? _selectedGender;
  String? _selectedCity;
  bool _locationEnabled = false;

  final List<String> _southAfricanCities = [
    'Cape Town',
    'Johannesburg',
    'Durban',
    'Pretoria',
    'Port Elizabeth',
    'Bloemfontein',
    'East London',
    'Kimberley',
    'Polokwane',
    'Nelspruit',
    'Rustenburg',
    'Pietermaritzburg',
    'Potchefstroom',
    'Welkom',
    'Klerksdorp',
    'Middelburg',
    'Vereeniging',
    'Soweto',
    'Sandton',
    'Centurion',
  ];

  void _continueToInterests() {
    if (_selectedGender == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select your gender preference'),
          backgroundColor: AppConfig.errorColor,
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => InterestsSelectionScreen(
          gender: _selectedGender!,
          city: _selectedCity,
          locationEnabled: _locationEnabled,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConfig.backgroundColor,
      body: Consumer2<AuthProvider, UserProfileProvider>(
        builder: (context, authProvider, profileProvider, child) {
          return LoadingOverlay(
            isLoading: profileProvider.isLoading,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(AppConfig.paddingLG),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 40),

                    // Progress Indicator
                    LinearProgressIndicator(
                      value: 0.5,
                      backgroundColor: AppConfig.textLight.withOpacity(0.3),
                      valueColor: const AlwaysStoppedAnimation<Color>(AppConfig.primaryColor),
                    ),

                    const SizedBox(height: AppConfig.paddingLG),

                    // Header
                    Text(
                      'Complete Your Profile',
                      style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppConfig.primaryColor,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: AppConfig.paddingSM),

                    Text(
                      'Help us personalize your experience',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppConfig.textSecondary,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 40),

                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // Gender Selection
                            Text(
                              'Gender Preference',
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: AppConfig.textPrimary,
                              ),
                            ),

                            const SizedBox(height: AppConfig.paddingMD),

                            ...Gender.values.map((gender) => _buildGenderOption(gender)),

                            const SizedBox(height: AppConfig.paddingXL),

                            // Location Section
                            Text(
                              'Location (Optional)',
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: AppConfig.textPrimary,
                              ),
                            ),

                            const SizedBox(height: AppConfig.paddingMD),

                            // Enable Location Switch
                            Card(
                              child: SwitchListTile(
                                title: const Text('Enable location services'),
                                subtitle: const Text('Get location-specific deals and promotions'),
                                value: _locationEnabled,
                                onChanged: (value) => setState(() => _locationEnabled = value),
                                activeThumbColor: AppConfig.primaryColor,
                              ),
                            ),

                            if (_locationEnabled) ...[
                              const SizedBox(height: AppConfig.paddingMD),

                              // City Selection
                              Card(
                                child: Padding(
                                  padding: const EdgeInsets.all(AppConfig.paddingMD),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Select Your City',
                                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(height: AppConfig.paddingSM),
                                      DropdownButtonFormField<String>(
                                        initialValue: _selectedCity,
                                        hint: const Text('Choose your city'),
                                        decoration: const InputDecoration(
                                          border: OutlineInputBorder(),
                                          contentPadding: EdgeInsets.symmetric(
                                            horizontal: AppConfig.paddingMD,
                                            vertical: AppConfig.paddingSM,
                                          ),
                                        ),
                                        items: _southAfricanCities.map((city) {
                                          return DropdownMenuItem(
                                            value: city,
                                            child: Text(city),
                                          );
                                        }).toList(),
                                        onChanged: (value) => setState(() => _selectedCity = value),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],

                            const SizedBox(height: AppConfig.paddingXL),

                            // Info Box
                            Container(
                              padding: const EdgeInsets.all(AppConfig.paddingMD),
                              decoration: BoxDecoration(
                                color: AppConfig.primaryColor.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(AppConfig.radiusMD),
                                border: Border.all(
                                  color: AppConfig.primaryColor.withOpacity(0.3),
                                ),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.info_outline,
                                    color: AppConfig.primaryColor,
                                    size: 20,
                                  ),
                                  const SizedBox(width: AppConfig.paddingSM),
                                  Expanded(
                                    child: Text(
                                      'Next, you\'ll select your interests to get personalized deals',
                                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                        color: AppConfig.primaryColor,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: AppConfig.paddingLG),

                    // Continue Button
                    CustomButton(
                      text: 'Continue',
                      onPressed: _continueToInterests,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildGenderOption(Gender gender) {
    final isSelected = _selectedGender == gender;
    String displayName;
    IconData icon;

    switch (gender) {
      case Gender.male:
        displayName = 'Male';
        icon = Icons.male;
        break;
      case Gender.female:
        displayName = 'Female';
        icon = Icons.female;
        break;
      case Gender.other:
        displayName = 'Other';
        icon = Icons.transgender;
        break;
      case Gender.preferNotToSay:
        displayName = 'Prefer not to say';
        icon = Icons.help_outline;
        break;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: AppConfig.paddingSM),
      child: GestureDetector(
        onTap: () => setState(() => _selectedGender = gender),
        child: Container(
          padding: const EdgeInsets.all(AppConfig.paddingMD),
          decoration: BoxDecoration(
            color: isSelected ? AppConfig.primaryColor.withOpacity(0.1) : AppConfig.surfaceColor,
            borderRadius: BorderRadius.circular(AppConfig.radiusMD),
            border: Border.all(
              color: isSelected ? AppConfig.primaryColor : AppConfig.textLight.withOpacity(0.3),
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              Icon(
                icon,
                color: isSelected ? AppConfig.primaryColor : AppConfig.textSecondary,
              ),
              const SizedBox(width: AppConfig.paddingMD),
              Text(
                displayName,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: isSelected ? AppConfig.primaryColor : AppConfig.textPrimary,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
              const Spacer(),
              if (isSelected)
                Icon(
                  Icons.check_circle,
                  color: AppConfig.primaryColor,
                ),
            ],
          ),
        ),
      ),
    );
  }
}