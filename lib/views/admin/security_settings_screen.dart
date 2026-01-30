import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart'; // Import the QR package
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';

class SecuritySettingsScreen extends StatefulWidget {
  const SecuritySettingsScreen({Key? key}) : super(key: key);

  @override
  State<SecuritySettingsScreen> createState() => _SecuritySettingsScreenState();
}

class _SecuritySettingsScreenState extends State<SecuritySettingsScreen> {
  bool _twoFactorEnabled = false;

  // Controllers for the main screen state (e.g., Change Password dialog)
  final TextEditingController _currentPasswordController =
      TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final TextEditingController _recoveryEmailController =
      TextEditingController();
  final TextEditingController _recoveryPhoneController =
      TextEditingController();

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    _recoveryEmailController.dispose();
    _recoveryPhoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.getSurfaceColor(context),
      appBar: PlatformAppBar(
        title: 'Security Settings',
        backgroundColor: AppConstants.getBackgroundColor(context),
        foregroundColor: AppConstants.getTextColor(context),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppDimensions.spacingSmall),
        child: Column(
          children: [
            _buildSection('Authentication', [
              _buildInfoTile(
                'Two-Factor Authentication',
                _twoFactorEnabled
                    ? 'Secure your account with an extra layer of verification.'
                    : 'Two-factor authentication is currently disabled.',
                Icons.security,
                _twoFactorEnabled,
                (value) => setState(() => _twoFactorEnabled = value),
              ),
              if (_twoFactorEnabled)
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Divider(
                        height: 1,
                        color: Colors.grey.withOpacity(0.2),
                      ),
                    ),
                    _buildActionTile(
                      'Authenticator App',
                      'Use an app like Google Authenticator',
                      Icons.qr_code_scanner,
                      () => _showAuthenticatorSetupDialog(),
                    ),
                    _buildActionTile(
                      'Text Message (SMS)',
                      'Receive verification codes by text',
                      Icons.sms,
                      () => _showSmsSetupDialog(),
                    ),
                  ],
                ),
            ]),
            const SizedBox(height: AppDimensions.spacingSmall),
            _buildSection('Password & Recovery', [
              const SizedBox(height: 4),
              _buildActionTile(
                'Change Password',
                'Update your account password',
                Icons.lock_outline,
                () => _showChangePasswordDialog(),
              ),
            ]),
          ],
        ),
      ),
    );
  }

  // WIDGET BUILDERS (Unchanged)

  Widget _buildSection(String title, List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: AppConstants.getBackgroundColor(context),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(
              top: AppDimensions.spacingMedium,
              left: AppDimensions.spacingMedium,
              right: AppDimensions.spacingMedium,
            ),
            child: Text(
              title,
              style: AppTextStyles.subheading.copyWith(
                color: AppConstants.getTextColor(context),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          ...children,
        ],
      ),
    );
  }

  Widget _buildInfoTile(String title, String description, IconData icon,
      bool value, ValueChanged<bool> onChanged) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.spacingSmall),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppConstants.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: AppConstants.primaryColor, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(title,
                    style: AppTextStyles.labelText
                        .copyWith(fontWeight: FontWeight.w600, color: AppConstants.getTextColor(context))),
              ),
              Switch(
                value: value,
                onChanged: onChanged,
                activeColor: AppConstants.primaryColor,
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(left: 48, right: 50),
            child: Text(
              description,
              style: AppTextStyles.bodyText
                  .copyWith(color: AppConstants.getTextSecondaryColor(context), fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionTile(
      String title, String subtitle, IconData icon, VoidCallback onTap) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppConstants.primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: AppConstants.primaryColor, size: 20),
      ),
      title: Text(title, style: AppTextStyles.labelText.copyWith(color: AppConstants.getTextColor(context))),
      subtitle: Text(subtitle,
          style: AppTextStyles.bodyText
              .copyWith(color: AppConstants.getTextSecondaryColor(context), fontSize: 12)),
      trailing: Icon(Icons.arrow_forward_ios,
          size: 16, color: AppConstants.getTextSecondaryColor(context)),
      onTap: onTap,
    );
  }

  // DIALOGS & LOGIC (Refactored)

  void _showAuthenticatorSetupDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        // Use the new dedicated Stateful Widget for the dialog's content
        return const _AuthenticatorDialog();
      },
    );
  }

  void _showSmsSetupDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        // Use the new dedicated Stateful Widget for the dialog's content
        return const _SmsDialog();
      },
    );
  }

  void _showChangePasswordDialog() {
    // This dialog is simple and uses controllers from the parent, so it doesn't need refactoring.
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Change Password'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _currentPasswordController,
                decoration: const InputDecoration(
                  labelText: 'Current Password',
                  border: OutlineInputBorder(),
                ),
                obscureText: true,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _newPasswordController,
                decoration: const InputDecoration(
                  labelText: 'New Password',
                  border: OutlineInputBorder(),
                ),
                obscureText: true,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _confirmPasswordController,
                decoration: const InputDecoration(
                  labelText: 'Confirm New Password',
                  border: OutlineInputBorder(),
                ),
                obscureText: true,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (_newPasswordController.text ==
                  _confirmPasswordController.text) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Password changed successfully!')),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Passwords do not match!')),
                );
              }
            },
            child: const Text('Change Password'),
          ),
        ],
      ),
    );
  }
}

// NEW DEDICATED WIDGET FOR AUTHENTICATOR DIALOG
class _AuthenticatorDialog extends StatefulWidget {
  const _AuthenticatorDialog({Key? key}) : super(key: key);

  @override
  State<_AuthenticatorDialog> createState() => _AuthenticatorDialogState();
}

class _AuthenticatorDialogState extends State<_AuthenticatorDialog> {
  late final TextEditingController _verificationCodeController;

  @override
  void initState() {
    super.initState();
    _verificationCodeController = TextEditingController();
  }

  @override
  void dispose() {
    _verificationCodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const secretKey = 'KVKFKC3TGBFXY2LHNBSF6YTB';
    const issuer = 'YourAppName';
    const userEmail = 'user@example.com';
    final uri =
        'otpauth://totp/$issuer:$userEmail?secret=$secretKey&issuer=$issuer';

    return AlertDialog(
      title: const Text('Set Up Authenticator App'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              '1. Scan the QR code with your authenticator app (e.g., Google Authenticator).',
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: 180,
              height: 180,
              child: QrImageView(
                data: uri,
                version: QrVersions.auto,
                backgroundColor: AppConstants.backgroundColor,
              ),
            ),
            const SizedBox(height: 16),
            const Text('Or enter this key manually:'),
            const SizedBox(height: 8),
            SelectableText(
              secretKey,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            const Text(
              '2. Enter the 6-digit code from your app to verify.',
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _verificationCodeController,
              keyboardType: TextInputType.number,
              maxLength: 6,
              textAlign: TextAlign.center,
              decoration: const InputDecoration(
                labelText: 'Verification Code',
                border: OutlineInputBorder(),
                counterText: '',
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            final code = _verificationCodeController.text;
            if (code.length == 6) {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                    content: Text('Authenticator app enabled successfully!')),
              );
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                    content: Text('Invalid code. Please try again.')),
              );
            }
          },
          child: const Text('Verify & Enable'),
        ),
      ],
    );
  }
}

// NEW DEDICATED WIDGET FOR SMS DIALOG
class _SmsDialog extends StatefulWidget {
  const _SmsDialog({Key? key}) : super(key: key);

  @override
  State<_SmsDialog> createState() => _SmsDialogState();
}

class _SmsDialogState extends State<_SmsDialog> {
  late final TextEditingController _phoneController;
  late final TextEditingController _codeController;
  bool _codeSent = false;

  @override
  void initState() {
    super.initState();
    _phoneController = TextEditingController();
    _codeController = TextEditingController();
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _codeController.dispose();
    super.dispose();
  }

  void _sendCode() {
    if (_phoneController.text.isNotEmpty) {
      setState(() {
        _codeSent = true;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Verification code sent!')),
      );
    }
  }

  void _verifyCode() {
    final code = _codeController.text;
    if (code == '123456') { // Mock verification
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('SMS verification enabled successfully!')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid code. Please try again.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Set Up by Text Message'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              !_codeSent
                  ? 'Enter your phone number to receive a verification code.'
                  : 'A 6-digit code was sent to your number. Please enter it below.',
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _phoneController,
              decoration: InputDecoration(
                labelText: 'Phone Number',
                border: const OutlineInputBorder(),
                filled: _codeSent,
                fillColor: AppConstants.getCardColor(context),
              ),
              keyboardType: TextInputType.phone,
              readOnly: _codeSent,
            ),
            const SizedBox(height: 16),
            if (_codeSent)
              TextField(
                controller: _codeController,
                decoration: const InputDecoration(
                  labelText: 'Verification Code',
                  border: OutlineInputBorder(),
                  counterText: '',
                ),
                keyboardType: TextInputType.number,
                maxLength: 6,
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: !_codeSent ? _sendCode : _verifyCode,
          child: Text(!_codeSent ? 'Send Code' : 'Verify & Enable'),
        ),
      ],
    );
  }
}