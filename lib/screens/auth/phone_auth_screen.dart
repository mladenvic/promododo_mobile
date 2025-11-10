import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../providers/auth_provider.dart' as app_auth;
import '../../config/app_config.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/loading_overlay.dart';

class PhoneAuthScreen extends StatefulWidget {
  const PhoneAuthScreen({super.key});

  @override
  State<PhoneAuthScreen> createState() => _PhoneAuthScreenState();
}

class _PhoneAuthScreenState extends State<PhoneAuthScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _codeController = TextEditingController();

  String? _verificationId;
  bool _codeSent = false;
  bool _isResending = false;

  @override
  void dispose() {
    _phoneController.dispose();
    _codeController.dispose();
    super.dispose();
  }

  String _formatPhoneNumber(String phone) {
    // Add South African country code if not present
    String formatted = phone.replaceAll(RegExp(r'[^0-9]'), '');

    if (formatted.startsWith('0')) {
      formatted = '+27${formatted.substring(1)}';
    } else if (!formatted.startsWith('+27')) {
      formatted = '+27$formatted';
    } else if (formatted.startsWith('27')) {
      formatted = '+$formatted';
    }

    return formatted;
  }

  Future<void> _sendVerificationCode() async {
    if (!_formKey.currentState!.validate()) return;

    final phoneNumber = _formatPhoneNumber(_phoneController.text);

    final authProvider = context.read<app_auth.AuthProvider>();

    await authProvider.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      onCodeSent: (verificationId, resendToken) {
        setState(() {
          _verificationId = verificationId;
          _codeSent = true;
          _isResending = false;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Verification code sent successfully'),
            backgroundColor: AppConfig.successColor,
          ),
        );
      },
      onError: (error) {
        setState(() => _isResending = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(error),
            backgroundColor: AppConfig.errorColor,
          ),
        );
      },
    );
  }

  Future<void> _verifyCode() async {
    if (_verificationId == null || _codeController.text.length != 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid 6-digit code'),
          backgroundColor: AppConfig.errorColor,
        ),
      );
      return;
    }

    try {
      final credential = PhoneAuthProvider.credential(
        verificationId: _verificationId!,
        smsCode: _codeController.text,
      );

      final authProvider = context.read<app_auth.AuthProvider>();
      final success = await authProvider.signInWithPhoneCredential(credential);

      if (!success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(authProvider.error ?? 'Verification failed'),
            backgroundColor: AppConfig.errorColor,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Invalid verification code: $e'),
            backgroundColor: AppConfig.errorColor,
          ),
        );
      }
    }
  }

  Future<void> _resendCode() async {
    setState(() => _isResending = true);
    await _sendVerificationCode();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConfig.backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Consumer<app_auth.AuthProvider>(
        builder: (context, authProvider, child) {
          return LoadingOverlay(
            isLoading: authProvider.isLoading || _isResending,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(AppConfig.paddingLG),
                child: _codeSent ? _buildVerificationView() : _buildPhoneInputView(),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPhoneInputView() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 40),

          // Header
          Icon(
            Icons.phone,
            size: 80,
            color: AppConfig.primaryColor,
          ),

          const SizedBox(height: AppConfig.paddingLG),

          Text(
            'Phone Verification',
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppConfig.primaryColor,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: AppConfig.paddingSM),

          Text(
            'Enter your phone number to receive a verification code',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: AppConfig.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 40),

          // Phone Number Field
          CustomTextField(
            controller: _phoneController,
            labelText: 'Phone Number',
            hintText: '081 234 5678',
            keyboardType: TextInputType.phone,
            prefixIcon: Icons.phone,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your phone number';
              }

              String cleaned = value.replaceAll(RegExp(r'[^0-9]'), '');
              if (cleaned.length < 9 || cleaned.length > 11) {
                return 'Please enter a valid phone number';
              }

              return null;
            },
          ),

          const SizedBox(height: AppConfig.paddingSM),

          Text(
            'We\'ll send you a 6-digit verification code',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppConfig.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: AppConfig.paddingXL),

          // Send Code Button
          CustomButton(
            text: 'Send Verification Code',
            onPressed: _sendVerificationCode,
          ),
        ],
      ),
    );
  }

  Widget _buildVerificationView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 40),

        // Header
        Icon(
          Icons.sms,
          size: 80,
          color: AppConfig.primaryColor,
        ),

        const SizedBox(height: AppConfig.paddingLG),

        Text(
          'Enter Verification Code',
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppConfig.primaryColor,
          ),
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: AppConfig.paddingSM),

        Text(
          'We sent a 6-digit code to:',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: AppConfig.textSecondary,
          ),
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: AppConfig.paddingSM),

        Text(
          _formatPhoneNumber(_phoneController.text),
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: AppConfig.primaryColor,
            fontWeight: FontWeight.w600,
          ),
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: 40),

        // Verification Code Field
        CustomTextField(
          controller: _codeController,
          labelText: 'Verification Code',
          hintText: '123456',
          keyboardType: TextInputType.number,
          prefixIcon: Icons.pin,
          maxLength: 6,
          textInputAction: TextInputAction.done,
          onFieldSubmitted: (_) => _verifyCode(),
        ),

        const SizedBox(height: AppConfig.paddingXL),

        // Verify Button
        CustomButton(
          text: 'Verify Code',
          onPressed: _verifyCode,
        ),

        const SizedBox(height: AppConfig.paddingLG),

        // Resend Code
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Didn't receive the code? ",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppConfig.textSecondary,
              ),
            ),
            TextButton(
              onPressed: _isResending ? null : _resendCode,
              child: Text(_isResending ? 'Resending...' : 'Resend'),
            ),
          ],
        ),

        const SizedBox(height: AppConfig.paddingSM),

        // Change Number
        TextButton(
          onPressed: () {
            setState(() {
              _codeSent = false;
              _verificationId = null;
              _codeController.clear();
            });
          },
          child: const Text('Use Different Number'),
        ),
      ],
    );
  }
}