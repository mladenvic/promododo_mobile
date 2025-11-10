import 'package:flutter/material.dart';
import '../config/app_config.dart';
import 'custom_button.dart';

class CustomErrorWidget extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;
  final IconData? icon;
  final String? title;

  const CustomErrorWidget({
    super.key,
    required this.message,
    this.onRetry,
    this.icon,
    this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppConfig.paddingLG),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon ?? Icons.error_outline,
            size: 64,
            color: AppConfig.errorColor,
          ),

          const SizedBox(height: AppConfig.paddingLG),

          Text(
            title ?? 'Oops! Something went wrong',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppConfig.textPrimary,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: AppConfig.paddingSM),

          Text(
            message,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppConfig.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: AppConfig.paddingLG),

          if (onRetry != null)
            CustomButton(
              text: 'Try Again',
              onPressed: onRetry,
              backgroundColor: AppConfig.errorColor,
              icon: const Icon(Icons.refresh, size: 20),
            ),
        ],
      ),
    );
  }
}

class EmptyStateWidget extends StatelessWidget {
  final String title;
  final String message;
  final IconData icon;
  final VoidCallback? onAction;
  final String? actionText;

  const EmptyStateWidget({
    super.key,
    required this.title,
    required this.message,
    required this.icon,
    this.onAction,
    this.actionText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppConfig.paddingLG),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 64,
            color: AppConfig.textLight,
          ),

          const SizedBox(height: AppConfig.paddingLG),

          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppConfig.textPrimary,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: AppConfig.paddingSM),

          Text(
            message,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppConfig.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: AppConfig.paddingLG),

          if (onAction != null && actionText != null)
            CustomButton(
              text: actionText!,
              onPressed: onAction,
              backgroundColor: AppConfig.primaryColor,
            ),
        ],
      ),
    );
  }
}

class NetworkErrorWidget extends StatelessWidget {
  final VoidCallback? onRetry;

  const NetworkErrorWidget({
    super.key,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return CustomErrorWidget(
      icon: Icons.wifi_off,
      title: 'No Internet Connection',
      message: 'Please check your internet connection and try again.',
      onRetry: onRetry,
    );
  }
}

class TimeoutErrorWidget extends StatelessWidget {
  final VoidCallback? onRetry;

  const TimeoutErrorWidget({
    super.key,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return CustomErrorWidget(
      icon: Icons.timer_off,
      title: 'Request Timeout',
      message: 'The request took too long to complete. Please try again.',
      onRetry: onRetry,
    );
  }
}

class ServerErrorWidget extends StatelessWidget {
  final VoidCallback? onRetry;

  const ServerErrorWidget({
    super.key,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return CustomErrorWidget(
      icon: Icons.dns,
      title: 'Server Error',
      message: 'Our servers are experiencing issues. Please try again later.',
      onRetry: onRetry,
    );
  }
}