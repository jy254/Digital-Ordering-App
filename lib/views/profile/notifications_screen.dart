import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool _pushNotifications = true;
  bool _emailNotifications = true;
  bool _orderUpdates = true;
  bool _promotions = false;
  bool _newProducts = true;
  bool _priceAlerts = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.getSurfaceColor(context),
      appBar: PlatformAppBar(
        title: 'Notifications',
        backgroundColor: AppConstants.getBackgroundColor(context),
      ),
      body: ListView(
        padding: EdgeInsets.all(AppDimensions.spacingMedium),
        children: [
          _buildSection(
            'General',
            [
              _buildSwitchTile(
                'Push Notifications',
                'Receive notifications on your device',
                _pushNotifications,
                (value) => setState(() => _pushNotifications = value),
              ),
              _buildSwitchTile(
                'Email Notifications',
                'Receive notifications via email',
                _emailNotifications,
                (value) => setState(() => _emailNotifications = value),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.spacingLarge),
          _buildSection(
            'Order Updates',
            [
              _buildSwitchTile(
                'Order Status Updates',
                'Get notified about order status changes',
                _orderUpdates,
                (value) => setState(() => _orderUpdates = value),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.spacingLarge),
          _buildSection(
            'Marketing',
            [
              _buildSwitchTile(
                'Promotions & Offers',
                'Receive special offers and discounts',
                _promotions,
                (value) => setState(() => _promotions = value),
              ),
              _buildSwitchTile(
                'New Products',
                'Get notified about new product arrivals',
                _newProducts,
                (value) => setState(() => _newProducts = value),
              ),
              _buildSwitchTile(
                'Price Alerts',
                'Get notified about price drops',
                _priceAlerts,
                (value) => setState(() => _priceAlerts = value),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(
            left: AppDimensions.spacingSmall,
            bottom: AppDimensions.spacingSmall,
          ),
          child: Text(
            title.toUpperCase(),
            style: AppTextStyles.labelText.copyWith(
              color: AppConstants.getTextColor(context),
              fontSize: 12,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
        ),
        Container(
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
          child: Column(children: children),
        ),
      ],
    );
  }

  Widget _buildSwitchTile(
    String title,
    String subtitle,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return SwitchListTile(
      title: Text(
        title,
        style: AppTextStyles.labelText.copyWith(
                              color : AppConstants.getTextColor(context)
,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: AppTextStyles.bodyText.copyWith(
          color: AppConstants.lightTextColor,
          fontSize: 12,
        ),
      ),
      value: value,
      onChanged: onChanged,
      activeColor: AppConstants.primaryColor,
      contentPadding: EdgeInsets.symmetric(
        horizontal: AppDimensions.spacingMedium,
        vertical: AppDimensions.spacingXSmall,
      ),
    );
  }
}