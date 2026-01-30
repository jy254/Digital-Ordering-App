import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/core/responsive_helper.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';
import 'package:vag2_app/views/profile/add_payment_method_screen.dart';
import 'package:vag2_app/views/profile/edit_payment_method_screen.dart';

class PaymentMethodsScreen extends StatefulWidget {
  const PaymentMethodsScreen({super.key});

  @override
  State<PaymentMethodsScreen> createState() => _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState extends State<PaymentMethodsScreen> {
  final List<Map<String, dynamic>> _paymentMethods = [
    {
      'id': '1',
      'type': 'card',
      'title': 'Visa ending in 1234',
      'subtitle': 'Expires 12/25',
      'icon': Icons.credit_card,
      'isDefault': true,
    },
    {
      'id': '2',
      'type': 'paypal',
      'title': 'PayPal',
      'subtitle': 'john.doe@example.com',
      'icon': Icons.account_balance_wallet,
      'isDefault': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.getSurfaceColor(context),
      appBar: PlatformAppBar(
        title: 'Payment Methods',
        backgroundColor: AppConstants.getBackgroundColor(context),
      ),
      body: _paymentMethods.isEmpty ? _buildEmptyState() : _buildPaymentMethodsList(),
      floatingActionButton: FloatingActionButton(
        onPressed: _addPaymentMethod,
        backgroundColor: AppConstants.primaryColor,
        foregroundColor: AppConstants.getBackgroundColor(context),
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
              Icons.payment_outlined,
              size: 80,
              color: AppConstants.primaryColor.withOpacity(0.6),
            ),
          ),
          SizedBox(height: AppDimensions.spacingLarge),
          Text(
            'No Payment Methods Yet',
            style: AppTextStyles.heading2.copyWith(
              color: AppConstants.getTextColor(context),
            ),
          ),
          SizedBox(height: AppDimensions.spacingSmall),
          Text(
            'Add your first payment method\nto get started',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyText.copyWith(
              color: AppConstants.getTextSecondaryColor(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethodsList() {
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: EdgeInsets.all(AppDimensions.spacingSmall),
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
                  child: _buildPaymentMethodCard(_paymentMethods[index], index),
                );
              },
              childCount: _paymentMethods.length,
            ),
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.only(bottom: 100),
        ),
      ],
    );
  }

  Widget _buildPaymentMethodCard(Map<String, dynamic> method, int index) {
    final isDefault = method['isDefault'] ?? false;
    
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
          onTap: () => _selectPaymentMethod(method),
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
                        method['icon'],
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
                              Flexible(
                                child: Text(
                                  method['title'],
                                  style: AppTextStyles.labelText.copyWith(
                                                        color : AppConstants.getTextColor(context)
,
                                    fontWeight: FontWeight.w700,
                                    fontSize: ResponsiveHelper.getResponsiveFontSize(
                                      context,
                                      mobile: method['title'].length > 20 ? 12 : 13,
                                      tablet: method['title'].length > 20 ? 14 : 15,
                                      desktop: method['title'].length > 20 ? 16 : 17,
                                    ),
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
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
                                        color: AppConstants.getCardColor(context),
                                        size: 12,
                                      ),
                                      SizedBox(width: 4),
                                      Text(
                                        'Default',
                                        style: AppTextStyles.bodyText.copyWith(
                                          color: AppConstants.getCardColor(context),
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
                          SizedBox(height: 2),
                          Row(
                            children: [
                              Icon(
                                method['type'] == 'card' 
                                    ? Icons.credit_card_outlined
                                    : Icons.account_balance_wallet_outlined,
                                size: 14,
                                color: AppConstants.getTextSecondaryColor(context),
                              ),
                              SizedBox(width: 4),
                              Flexible(
                                child: Text(
                                  method['subtitle'],
                                  style: AppTextStyles.bodyText.copyWith(
                                    color: AppConstants.getTextSecondaryColor(context),
                                    fontSize: method['subtitle'].length > 25 ? 10 : 12,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                ),
                              ),
                            ],
                          ),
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
                      onSelected: (value) => _handlePaymentMethodAction(value, index),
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
                            Icons.security_outlined,
                            size: 16,
                            color: AppConstants.primaryColor,
                          ),
                          SizedBox(width: 6),
                          Text(
                            'Secure Payment',
                            style: AppTextStyles.bodyText.copyWith(
                              color: AppConstants.primaryColor,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      if (method['type'] == 'card') ...[
                        SizedBox(height: 4),
                        Text(
                          'Your card information is encrypted and secure',
                          style: AppTextStyles.bodyText.copyWith(
                            color: AppConstants.getTextSecondaryColor(context),
                            fontSize: 11,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ] else ...[
                        SizedBox(height: 4),
                        Text(
                          'PayPal provides buyer protection for your purchases',
                          style: AppTextStyles.bodyText.copyWith(
                            color: AppConstants.getTextSecondaryColor(context),
                            fontSize: 11,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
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

  // IconData _getPaymentIcon(String type) {
  //   switch (type.toLowerCase()) {
  //     case 'card':
  //       return Icons.credit_card_rounded;
  //     case 'paypal':
  //       return Icons.account_balance_wallet_rounded;
  //     default:
  //       return Icons.payment_rounded;
  //   }
  // }

  void _selectPaymentMethod(Map<String, dynamic> method) {
    // Handle payment method selection if needed
    // Removed SnackBar alert
  }

  void _addPaymentMethod() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AddPaymentMethodScreen(),
      ),
    );
    
    if (result != null) {
      setState(() {
        if (result['isDefault']) {
          // Set all other methods as non-default
          for (var method in _paymentMethods) {
            method['isDefault'] = false;
          }
        }
        _paymentMethods.add(result);
      });
    }
  }

  void _handlePaymentMethodAction(String action, int index) async {
    switch (action) {
      case 'edit':
        final result = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => EditPaymentMethodScreen(paymentMethod: _paymentMethods[index]),
          ),
        );
        
        if (result != null) {
          setState(() {
            // If this is set as default, make others non-default
            if (result['isDefault']) {
              for (var method in _paymentMethods) {
                method['isDefault'] = false;
              }
            }
            _paymentMethods[index] = result;
          });
        }
        break;
      case 'default':
        setState(() {
          for (var method in _paymentMethods) {
            method['isDefault'] = false;
          }
          _paymentMethods[index]['isDefault'] = true;
        });
        break;
      case 'delete':
        setState(() {
          _paymentMethods.removeAt(index);
        });
        break;
    }
  }
}