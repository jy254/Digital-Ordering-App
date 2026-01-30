import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/text_styles.dart';
// import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';

class SystemSettingsScreen extends StatefulWidget {
  const SystemSettingsScreen({Key? key}) : super(key: key);

  @override
  State<SystemSettingsScreen> createState() => _SystemSettingsScreenState();
}

class _SystemSettingsScreenState extends State<SystemSettingsScreen> {
  bool _notificationsEnabled = true;
  bool _emailNotifications = true;
  bool _pushNotifications = true;
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.surfaceColor, // iOS system background
      appBar: PlatformAppBar(
        title: 'System Settings',
        backgroundColor: Colors.white,
        foregroundColor: AppConstants.textColor,
        // actions: [
        //   Container(
        //     margin: const EdgeInsets.only(right: 16, top: 8, bottom: 8),
        //     child: ElevatedButton(
        //       onPressed: _saveSettings,
        //       style: ElevatedButton.styleFrom(
        //         backgroundColor: AppConstants.primaryColor,
        //         foregroundColor: Colors.white,
        //         elevation: 0,
        //         shape: RoundedRectangleBorder(
        //           borderRadius: BorderRadius.circular(20),
        //         ),
        //         padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        //       ),
        //       child: const Text(
        //         'Save',
        //         style: TextStyle(
        //           fontWeight: FontWeight.w600,
        //           fontSize: 14,
        //         ),
        //       ),
        //     ),
        //   ),
        // ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // _buildSectionCard(
            //   'General',
            //   Icons.settings,
            //   [
            //     // _buildDropdownSetting(
            //     //   'Language',
            //     //   _selectedLanguage,
            //     //   ['English', 'Spanish', 'French', 'German'],
            //     //   (value) => setState(() => _selectedLanguage = value!),
            //     // ),
            //     _buildDropdownSetting(
            //       'Currency',
            //       _selectedCurrency,
            //       ['USD', 'EUR', 'GBP', 'JPY'],
            //       (value) => setState(() => _selectedCurrency = value!),
            //     ),
            //     _buildDropdownSetting(
            //       'Time Zone',
            //       _selectedTimeZone,
            //       ['UTC', 'EST', 'PST', 'GMT'],
            //       (value) => setState(() => _selectedTimeZone = value!),
            //     ),
            //   ],
            // ),
            // const SizedBox(height: 16),
            _buildSectionCard(
              'Notifications',
              Icons.notifications,
              [
                _buildSwitchSetting(
                  'Enable Notifications',
                  'Receive system notifications',
                  _notificationsEnabled,
                  (value) => setState(() => _notificationsEnabled = value),
                ),
                _buildSwitchSetting(
                  'Email Notifications',
                  'Receive notifications via email',
                  _emailNotifications,
                  (value) => setState(() => _emailNotifications = value),
                ),
                _buildSwitchSetting(
                  'Push Notifications',
                  'Receive push notifications on mobile',
                  _pushNotifications,
                  (value) => setState(() => _pushNotifications = value),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildSectionCard(
              'System Management',
              Icons.admin_panel_settings,
              [
                
                _buildActionSetting(
                  'Export Data',
                  'Export system data for backup',
                  Icons.download,
                  _exportData,
                ),
                
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard(String title, IconData icon, List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            spreadRadius: 0,
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppConstants.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icon,
                    color: AppConstants.primaryColor,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 16),
                Text(
                  title,
                  style: AppTextStyles.heading2.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppConstants.textColor,
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 1,
            color: Colors.grey.withOpacity(0.1),
          ),
          ...children,
        ],
      ),
    );
  }

  Widget _buildSwitchSetting(String title, String subtitle, bool value, ValueChanged<bool> onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.bodyText.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: AppTextStyles.bodyText.copyWith(
                    color: AppConstants.lightTextColor,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          Transform.scale(
            scale: 0.8,
            child: Switch(
              value: value,
              onChanged: onChanged,
              activeColor: AppConstants.primaryColor,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
          ),
        ],
      ),
    );
  }

  

  Widget _buildActionSetting(String title, String subtitle, IconData icon, VoidCallback onTap, {bool isDestructive = false}) {
    return Container(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 30, vertical: 8),
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isDestructive ? Colors.red.withOpacity(0.1) : AppConstants.primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            color: isDestructive ? Colors.red : AppConstants.primaryColor,
            size: 20,
          ),
        ),
        title: Text(
          title,
          style: AppTextStyles.bodyText.copyWith(
            color: isDestructive ? Colors.red : AppConstants.textColor,
            fontWeight: FontWeight.w500,
            fontSize: 16,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: AppTextStyles.bodyText.copyWith(
            color: AppConstants.lightTextColor,
            fontSize: 13,
          ),
        ),
        trailing: Icon(
          Icons.chevron_right,
          color: Colors.grey[400],
          size: 20,
        ),
        onTap: onTap,
      ),
    );
  }

  

  void _exportData() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Data export started...')),
    );
  }

}