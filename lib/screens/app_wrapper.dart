import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/user_profile_provider.dart';
import 'auth/login_screen.dart';
import 'onboarding/profile_setup_screen.dart';
import 'home/main_navigation_screen.dart';

class AppWrapper extends StatelessWidget {
  const AppWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        // Show loading while checking auth state
        if (authProvider.isLoading) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        // User not authenticated - show login
        if (!authProvider.isAuthenticated) {
          return const LoginScreen();
        }

        // User authenticated - check if profile is complete
        return Consumer<UserProfileProvider>(
          builder: (context, profileProvider, child) {
            final userProfile = authProvider.userProfile;

            // Profile not loaded or incomplete - show profile setup
            if (userProfile == null ||
                userProfile.interests.isEmpty ||
                userProfile.gender == null) {
              return const ProfileSetupScreen();
            }

            // Everything is ready - show main app
            return const MainNavigationScreen();
          },
        );
      },
    );
  }
}