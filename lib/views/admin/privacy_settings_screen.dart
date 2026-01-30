import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';

class PrivacySettingsScreen extends StatefulWidget {
  const PrivacySettingsScreen({Key? key}) : super(key: key);

  @override
  State<PrivacySettingsScreen> createState() => _PrivacySettingsScreenState();
}

class _PrivacySettingsScreenState extends State<PrivacySettingsScreen> {
  bool _dataCollection = true;
  bool _analyticsTracking = true;
  bool _crashReporting = true;
  bool _performanceMonitoring = true;
  bool _locationTracking = false;
  bool _cameraAccess = true;
  bool _microphoneAccess = false;
  bool _contactsAccess = false;
  String _dataRetention = '2 years';
  
  final List<String> _retentionOptions = ['6 months', '1 year', '2 years', '5 years', 'Indefinite'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.surfaceColor,
      appBar: PlatformAppBar(
        title: 'Privacy Settings',
        backgroundColor: AppConstants.backgroundColor,
        foregroundColor: AppConstants.textColor,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppDimensions.spacingMedium),
        child: Column(
          children: [
            _buildSection('Data Collection', [
              _buildSwitchTile(
                'Data Collection',
                'Allow collection of usage data',
                Icons.data_usage,
                _dataCollection,
                (value) => setState(() => _dataCollection = value),
              ),
              _buildSwitchTile(
                'Analytics Tracking',
                'Help improve the app with usage analytics',
                Icons.analytics,
                _analyticsTracking,
                (value) => setState(() => _analyticsTracking = value),
              ),
              _buildSwitchTile(
                'Crash Reporting',
                'Automatically send crash reports',
                Icons.bug_report,
                _crashReporting,
                (value) => setState(() => _crashReporting = value),
              ),
              _buildSwitchTile(
                'Performance Monitoring',
                'Monitor app performance metrics',
                Icons.speed,
                _performanceMonitoring,
                (value) => setState(() => _performanceMonitoring = value),
              ),
            ]),
            
            const SizedBox(height: 24),
            
            _buildSection('Device Permissions', [
              _buildSwitchTile(
                'Location Tracking',
                'Access device location for features',
                Icons.location_on,
                _locationTracking,
                (value) => setState(() => _locationTracking = value),
              ),
              _buildSwitchTile(
                'Camera Access',
                'Allow camera access for photos',
                Icons.camera_alt,
                _cameraAccess,
                (value) => setState(() => _cameraAccess = value),
              ),
              _buildSwitchTile(
                'Microphone Access',
                'Allow microphone access for audio',
                Icons.mic,
                _microphoneAccess,
                (value) => setState(() => _microphoneAccess = value),
              ),
              _buildSwitchTile(
                'Contacts Access',
                'Access contacts for sharing features',
                Icons.contacts,
                _contactsAccess,
                (value) => setState(() => _contactsAccess = value),
              ),
            ]),
            
            const SizedBox(height: 24),
            
            _buildSection('Data Management', [
              _buildDropdownTile(
                'Data Retention Period',
                'How long to keep user data',
                Icons.schedule,
                _dataRetention,
                _retentionOptions,
                (value) => setState(() => _dataRetention = value!),
              ),
              _buildActionTile(
                'Export User Data',
                'Download all collected user data',
                Icons.download,
                () => _exportData(),
              ),
              _buildActionTile(
                'Delete User Data',
                'Permanently delete all user data',
                Icons.delete_forever,
                () => _showDeleteDataDialog(),
              ),
            ]),
            
            const SizedBox(height: 24),
            
            _buildSection('Privacy Controls', [
              _buildActionTile(
                'Privacy Policy',
                'View current privacy policy',
                Icons.policy,
                () => _viewPrivacyPolicy(),
              ),
              _buildActionTile(
                'Data Processing Agreement',
                'View data processing terms',
                Icons.description,
                () => _viewDataProcessingAgreement(),
              ),
              _buildActionTile(
                'Cookie Settings',
                'Manage cookie preferences',
                Icons.cookie,
                () => _manageCookies(),
              ),
            ]),
            
            const SizedBox(height: 32),
            
            // _buildSaveButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: AppConstants.backgroundColor,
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
            padding: EdgeInsets.all(AppDimensions.spacingMedium),
            child: Text(
              title,
              style: AppTextStyles.heading3.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          ...children,
        ],
      ),
    );
  }

  Widget _buildSwitchTile(String title, String subtitle, IconData icon, bool value, ValueChanged<bool> onChanged) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppConstants.primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: AppConstants.primaryColor, size: 20),
      ),
      title: Text(title, style: AppTextStyles.labelText),
      subtitle: Text(subtitle, style: AppTextStyles.bodyText.copyWith(color: AppConstants.lightTextColor)),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: AppConstants.primaryColor,
      ),
    );
  }

  Widget _buildDropdownTile(String title, String subtitle, IconData icon, String value, List<String> options, ValueChanged<String?> onChanged) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppConstants.primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: AppConstants.primaryColor, size: 20),
      ),
      title: Text(title, style: AppTextStyles.labelText),
      subtitle: Text(subtitle, style: AppTextStyles.bodyText.copyWith(color: AppConstants.lightTextColor)),
      trailing: DropdownButton<String>(
        value: value,
        items: options.map((option) => DropdownMenuItem(value: option, child: Text(option))).toList(),
        onChanged: onChanged,
        underline: Container(),
      ),
    );
  }

  Widget _buildActionTile(String title, String subtitle, IconData icon, VoidCallback onTap) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppConstants.primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: AppConstants.primaryColor, size: 20),
      ),
      title: Text(title, style: AppTextStyles.labelText),
      subtitle: Text(subtitle, style: AppTextStyles.bodyText.copyWith(color: AppConstants.lightTextColor)),
      trailing: Icon(Icons.arrow_forward_ios, size: 16, color: AppConstants.lightTextColor),
      onTap: onTap,
    );
  }

  // Widget _buildSaveButton() {
  //   return SizedBox(
  //     width: double.infinity,
  //     child: ElevatedButton(
  //       onPressed: _saveSettings,
  //       style: ElevatedButton.styleFrom(
  //         backgroundColor: AppConstants.primaryColor,
  //         foregroundColor: Colors.white,
  //         padding: EdgeInsets.symmetric(vertical: AppDimensions.spacingMedium),
  //         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  //       ),
  //       child: Text('Save Privacy Settings', style: AppTextStyles.labelText.copyWith(color: Colors.white)),
  //     ),
  //   );
  // }

  // void _saveSettings() {
  //   ScaffoldMessenger.of(context).showSnackBar(
  //     const SnackBar(content: Text('Privacy settings saved successfully!')),
  //   );
  // }

  void _exportData() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Data export initiated. You will receive an email with download link.')),
    );
  }

  void _showDeleteDataDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete All Data'),
        content: const Text('This action cannot be undone. All user data will be permanently deleted.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Data deletion process initiated.')),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppConstants.errorColor),
            child: const Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _viewPrivacyPolicy() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Opening privacy policy...')),
    );
  }

  void _viewDataProcessingAgreement() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Opening data processing agreement...')),
    );
  }

  void _manageCookies() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Opening cookie management...')),
    );
  }
}