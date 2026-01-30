import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/core/responsive_helper.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';
import 'add_address_screen.dart';
import 'package:vag2_app/views/profile/edit_address_screen.dart';

class AddressesScreen extends StatefulWidget {
  const AddressesScreen({super.key});

  @override
  State<AddressesScreen> createState() => _AddressesScreenState();
}

class _AddressesScreenState extends State<AddressesScreen> {
  final List<Map<String, dynamic>> _addresses = [
    {
      'id': '1',
      'title': 'Home',
      'address': '123 Main Street, Apt 4B',
      'city': 'New York, NY 10001',
      'landmark': 'Near Central Park',
      'phone': '+1 (555) 123-4567',
      'isDefault': true,
    },
    {
      'id': '2',
      'title': 'Work',
      'address': '456 Business Ave, Suite 200',
      'city': 'New York, NY 10002',
      'landmark': 'Next to Starbucks',
      'phone': '+1 (555) 987-6543',
      'isDefault': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.getSurfaceColor(context),
      appBar: PlatformAppBar(
        title: 'Delivery Addresses',
        backgroundColor: AppConstants.getBackgroundColor(context),
      ),
      body: _addresses.isEmpty ? _buildEmptyState() : _buildAddressList(),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNewAddress,
        backgroundColor: AppConstants.primaryColor,
        foregroundColor:AppConstants.getBackgroundColor(context),
        elevation: 8,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(AppDimensions.spacingLarge),
            decoration: BoxDecoration(
              color: AppConstants.primaryColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.location_off_rounded,
              size: 80,
              color: AppConstants.primaryColor.withOpacity(0.6),
            ),
          ),
          SizedBox(height: AppDimensions.spacingLarge),
          Text(
            'No Addresses Yet',
            style: AppTextStyles.heading2.copyWith(
              color: AppConstants.getTextColor(context),
            ),
          ),
          SizedBox(height: AppDimensions.spacingSmall),
          Text(
            'Add your first delivery address\nto get started',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyText.copyWith(
              color: AppConstants.getTextSecondaryColor(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddressList() {
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: EdgeInsets.all(AppDimensions.spacingSmall),
          sliver: SliverToBoxAdapter(
            // child: Container(
            //   padding: EdgeInsets.all(AppDimensions.spacingMedium),
            //   decoration: BoxDecoration(
            //     gradient: LinearGradient(
            //       colors: [
            //         AppConstants.primaryColor.withOpacity(0.1),
            //         AppConstants.primaryColor.withOpacity(0.05),
            //       ],
            //       begin: Alignment.topLeft,
            //       end: Alignment.bottomRight,
            //     ),
            //     borderRadius: BorderRadius.circular(
            //       AppConstants.getPlatformBorderRadius(context),
            //     ),
            //     border: Border.all(
            //       color: AppConstants.primaryColor.withOpacity(0.2),
            //     ),
            //   ),
            //   // child: Row(
            //   //   children: [
            //   //     Container(
            //   //       padding: EdgeInsets.all(AppDimensions.spacingSmall),
            //   //       decoration: BoxDecoration(
            //   //         color: AppConstants.primaryColor,
            //   //         borderRadius: BorderRadius.circular(
            //   //           AppConstants.getPlatformBorderRadius(context),
            //   //         ),
            //   //       ),
            //   //       // child: Icon(
            //   //       //   Icons.info_outline_rounded,
            //   //       //   color: Colors.white,
            //   //       //   size: ResponsiveHelper.getResponsiveIconSize(
            //   //       //     context,
            //   //       //     mobile: 20,
            //   //       //     tablet: 22,
            //   //       //     desktop: 24,
            //   //       //   ),
            //   //       // ),
            //   //     ),
            //   //     SizedBox(width: AppDimensions.spacingMedium),
            //   //     Expanded(
            //   //       child: Column(
            //   //         crossAxisAlignment: CrossAxisAlignment.start,
            //   //         children: [
            //   //           // Text(
            //   //           //   'Quick Tip',
            //   //           //   style: AppTextStyles.labelText.copyWith(
            //   //           //     fontWeight: FontWeight.w600,
            //   //           //     color: AppConstants.primaryColor,
            //   //           //   ),
            //   //           // ),
            //   //           // Text(
            //   //           //   'Set a default address for faster checkout',
            //   //           //   style: AppTextStyles.bodyText.copyWith(
            //   //           //     color: AppConstants.textColor,
            //   //           //     fontSize: 14,
            //   //           //   ),
            //   //           // ),
            //   //         ],
            //   //       ),
            //   //     ),
            //   //   ],
            //   // ),
            // ),
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.spacingMedium,
          ),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return Container(
                  margin: EdgeInsets.only(bottom: AppDimensions.spacingMedium),
                  child: _buildAddressCard(_addresses[index], index),
                );
              },
              childCount: _addresses.length,
            ),
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.only(bottom: 100),
        ),
      ],
    );
  }

  Widget _buildAddressCard(Map<String, dynamic> address, int index) {
    final isDefault = address['isDefault'] ?? false;
    
    return Container(
      decoration: BoxDecoration(
        color: AppConstants.getBackgroundColor(context),
        borderRadius: BorderRadius.circular(
          AppConstants.getPlatformBorderRadius(context) + 4,
        ),
        border: isDefault 
            ? Border.all(
                color: AppConstants.primaryColor,
                width: 2,
              )
            : Border.all(
                color: Colors.grey.withOpacity(0.2),
                width: 1,
              ),
        boxShadow: [
          BoxShadow(
            color: isDefault 
                ? AppConstants.primaryColor.withOpacity(0.15)
                : Colors.black.withOpacity(0.08),
            blurRadius: isDefault ? 15 : 10,
            offset: const Offset(0, 4),
            spreadRadius: isDefault ? 2 : 0,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(
            AppConstants.getPlatformBorderRadius(context) + 4,
          ),
          onTap: () => _selectAddress(address),
          child: Padding(
            padding: EdgeInsets.all(AppDimensions.spacingMedium + 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(AppDimensions.spacingSmall),
                      decoration: BoxDecoration(
                        color: isDefault 
                            ? AppConstants.primaryColor
                            : AppConstants.primaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(
                          AppConstants.getPlatformBorderRadius(context),
                        ),
                      ),
                      child: Icon(
                        _getAddressIcon(address['title']),
                        color: isDefault 
                            ? AppConstants.getBackgroundColor(context)
                            : AppConstants.primaryColor,
                        size: ResponsiveHelper.getResponsiveIconSize(
                          context,
                          mobile: 20,
                          tablet: 22,
                          desktop: 24,
                        ),
                      ),
                    ),
                    SizedBox(width: AppDimensions.spacingMedium),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                address['title'],
                                style: AppTextStyles.labelText.copyWith(
                                                      color : AppConstants.getTextColor(context)
,
                                  fontWeight: FontWeight.w700,
                                  fontSize: ResponsiveHelper.getResponsiveFontSize(
                                    context,
                                    mobile: 16,
                                    tablet: 18,
                                    desktop: 20,
                                  ),
                                ),
                              ),
                              if (isDefault) ...[
                                SizedBox(width: AppDimensions.spacingSmall),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        AppConstants.primaryColor,
                                        AppConstants.primaryColor.withOpacity(0.8),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                    boxShadow: [
                                      BoxShadow(
                                        color: AppConstants.primaryColor.withOpacity(0.3),
                                        blurRadius: 4,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.star_rounded,
                                        color: Colors.white,
                                        size: 12,
                                      ),
                                      SizedBox(width: 4),
                                      Text(
                                        'Default',
                                        style: AppTextStyles.bodyText.copyWith(
                                          color: Colors.white,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ],
                          ),
                          if (address['phone'] != null) ...[
                            SizedBox(height: 2),
                            Row(
                              children: [
                                Icon(
                                  Icons.phone_outlined,
                                  size: 14,
                                  color: AppConstants.getTextSecondaryColor(context),
                                ),
                                SizedBox(width: 4),
                                Text(
                                  address['phone'],
                                  style: AppTextStyles.bodyText.copyWith(
                                    color: AppConstants.getTextSecondaryColor(context), 
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                    PopupMenuButton(
                      icon: Icon(
                        Icons.more_vert_rounded,
                        color: AppConstants.getTextSecondaryColor(context),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppConstants.getPlatformBorderRadius(context),
                        ),
                      ),
                      itemBuilder: (context) => [
                        PopupMenuItem(
                          value: 'edit',
                          child: Row(
                            children: [
                              Icon(Icons.edit_outlined, size: 18),
                              SizedBox(width: 8),
                              Text('Edit'),
                            ],
                          ),
                        ),
                        if (!isDefault)
                          PopupMenuItem(
                            value: 'default',
                            child: Row(
                              children: [
                                Icon(Icons.star_outline_rounded, size: 18),
                                SizedBox(width: 8),
                                Text('Set as Default'),
                              ],
                            ),
                          ),
                        PopupMenuItem(
                          value: 'delete',
                          child: Row(
                            children: [
                              Icon(Icons.delete_outline_rounded, size: 18, color: AppConstants.errorColor),
                              SizedBox(width: 8),
                              Text('Delete', style: TextStyle(color: AppConstants.errorColor)),
                            ],
                          ),
                        ),
                      ],
                      onSelected: (value) => _handleAddressAction(value, index),
                    ),
                  ],
                ),
                SizedBox(height: AppDimensions.spacingMedium),
                Container(
                  padding: EdgeInsets.all(AppDimensions.spacingMedium),
                  decoration: BoxDecoration(
                    color: AppConstants.getSurfaceColor(context),
                    borderRadius: BorderRadius.circular(
                      AppConstants.getPlatformBorderRadius(context),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.location_on_outlined,
                            size: 16,
                            color: AppConstants.primaryColor,
                          ),
                          SizedBox(width: AppDimensions.spacingSmall),
                          Expanded(
                            child: Text(
                              address['address'],
                              style: AppTextStyles.bodyText.copyWith(
                                color : AppConstants.getTextColor(context)
,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: AppDimensions.spacingSmall),
                      Row(
                        children: [
                          Icon(
                            Icons.location_city_outlined,
                            size: 16,
                            color: AppConstants.getTextSecondaryColor(context),
                          ),
                          SizedBox(width: AppDimensions.spacingSmall),
                          Expanded(
                            child: Text(
                              address['city'],
                              style: AppTextStyles.bodyText.copyWith(
                                color : AppConstants.getTextSecondaryColor(context),
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (address['landmark'] != null && address['landmark'].isNotEmpty) ...[
                        SizedBox(height: AppDimensions.spacingSmall),
                        Row(
                          children: [
                            Icon(
                              Icons.place_outlined,
                              size: 16,
                              color: AppConstants.getTextSecondaryColor(context),
                            ),
                            SizedBox(width: AppDimensions.spacingSmall),
                            Expanded(
                              child: Text(
                                address['landmark'],
                                style: AppTextStyles.bodyText.copyWith(
                                  color : AppConstants.getTextSecondaryColor(context),
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  IconData _getAddressIcon(String title) {
    switch (title.toLowerCase()) {
      case 'home':
        return Icons.home_rounded;
      case 'work':
        return Icons.work_rounded;
      default:
        return Icons.location_on_rounded;
    }
  }

  void _selectAddress(Map<String, dynamic> address) {
    // Handle address selection silently
    // Address selected: ${address['title']}
  }

  void _addNewAddress() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AddAddressScreen(),
      ),
    );
    
    if (result != null) {
      setState(() {
        // If this is set as default, make others non-default
        if (result['isDefault']) {
          for (var addr in _addresses) {
            addr['isDefault'] = false;
          }
        }
        _addresses.add(result);
      });
    }
  }

  void _handleAddressAction(String action, int index) async {
    switch (action) {
      case 'edit':
        final result = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => EditAddressScreen(address: _addresses[index]),
          ),
        );
        
        if (result != null) {
          setState(() {
            // If this is set as default, make others non-default
            if (result['isDefault']) {
              for (var addr in _addresses) {
                addr['isDefault'] = false;
              }
            }
            _addresses[index] = result;
          });
        }
        break;
      case 'default':
        setState(() {
          for (var addr in _addresses) {
            addr['isDefault'] = false;
          }
          _addresses[index]['isDefault'] = true;
        });
        break;
      case 'delete':
        setState(() {
          _addresses.removeAt(index);
        });
        break;
    }
  }
}