import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';

class NotificationPreferencesScreen extends StatefulWidget {
  const NotificationPreferencesScreen({Key? key}) : super(key: key);

  @override
  State<NotificationPreferencesScreen> createState() => _NotificationPreferencesScreenState();
}

class _NotificationPreferencesScreenState extends State<NotificationPreferencesScreen> {
  bool _pushNotifications = true;
  bool _emailNotifications = true;
  bool _smsNotifications = false;
  
  // Admin specific notifications
  bool _userRegistrations = true;
  bool _orderAlerts = true;
  bool _systemAlerts = true;
  bool _securityAlerts = true;
  bool _reportNotifications = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.surfaceColor,
      appBar: PlatformAppBar(
        title: 'Notification Preferences',
        backgroundColor: AppConstants.backgroundColor,
        foregroundColor: AppConstants.textColor,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppDimensions.spacingSmall),
        child: Column(
          children: [
            _buildSection('Delivery Methods', [
                                        const SizedBox(height: 10),

              _buildSwitchTile(
                'Push Notifications',
                'Receive notifications on this device',
                Icons.notifications,
                _pushNotifications,
                (value) => setState(() => _pushNotifications = value),
              ),
              _buildSwitchTile(
                'Email Notifications',
                'Receive notifications via email',
                Icons.email,
                _emailNotifications,
                (value) => setState(() => _emailNotifications = value),
              ),
              _buildSwitchTile(
                'SMS Notifications',
                'Receive critical alerts via SMS',
                Icons.sms,
                _smsNotifications,
                (value) => setState(() => _smsNotifications = value),
              ),
            ]),
            
            const SizedBox(height: 24),
            
            _buildSection('Admin Notifications', [
                          const SizedBox(height: 10),

              _buildSwitchTile(
                'User Registrations',
                'New user sign-ups and account changes',
                Icons.person_add,
                _userRegistrations,
                (value) => setState(() => _userRegistrations = value),
              ),
              _buildSwitchTile(
                'Order Alerts',
                'New orders and order status changes',
                Icons.shopping_cart,
                _orderAlerts,
                (value) => setState(() => _orderAlerts = value),
              ),
              _buildSwitchTile(
                'System Alerts',
                'System performance and errors',
                Icons.warning,
                _systemAlerts,
                (value) => setState(() => _systemAlerts = value),
              ),
              _buildSwitchTile(
                'Security Alerts',
                'Login attempts and security events',
                Icons.security,
                _securityAlerts,
                (value) => setState(() => _securityAlerts = value),
              ),
              _buildSwitchTile(
                'Report Notifications',
                'Daily and weekly business reports',
                Icons.analytics,
                _reportNotifications,
                (value) => setState(() => _reportNotifications = value),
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
padding: EdgeInsets.only(
              top: AppDimensions.spacingMedium,
              left: AppDimensions.spacingMedium,
              right: AppDimensions.spacingMedium,
            ),            child: Text(
              title,
              style: AppTextStyles.subheading.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          ...children,
                        const SizedBox(height: AppDimensions.spacingXSmall),

        ],
      ),
    );
  }

  Widget _buildSwitchTile(String title, String subtitle, IconData icon, bool value, ValueChanged<bool> onChanged) {
    return ListTile(
      leading: Container(
      padding: EdgeInsets.all(AppDimensions.spacingXSmall),
        decoration: BoxDecoration(
          color: AppConstants.primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: AppConstants.primaryColor, size: 20),
      ),
      title: Text(title, style: AppTextStyles.labelText.copyWith(fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle, style: AppTextStyles.bodyText.copyWith(fontSize:12,color: AppConstants.lightTextColor)),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: AppConstants.primaryColor,
      ),
    );
  }

  Widget _buildTimeTile(String title, String subtitle, IconData icon, String time, ValueChanged<String> onChanged) {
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
      trailing: TextButton(
        onPressed: () => _selectTime(context, time, onChanged),
        child: Text(time, style: AppTextStyles.labelText.copyWith(color: AppConstants.primaryColor)),
      ),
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
  //         padding: EdgeInsets.symmetric(vertical: AppDimensions.spacingSmall),
  //         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  //       ),
  //       child: Text('Save Preferences', style: AppTextStyles.labelText.copyWith(color: Colors.white)),
  //     ),
  //   );
  // }

  Future<void> _selectTime(BuildContext context, String currentTime, ValueChanged<String> onChanged) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(
        hour: int.parse(currentTime.split(':')[0]),
        minute: int.parse(currentTime.split(':')[1]),
      ),
    );
    if (picked != null) {
      final formattedTime = '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
      onChanged(formattedTime);
    }
  }

  void _saveSettings() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Notification preferences saved successfully!')),
    );
  }
}