import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/core/responsive_helper.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';

class AddPaymentMethodScreen extends StatefulWidget {
  const AddPaymentMethodScreen({super.key});

  @override
  State<AddPaymentMethodScreen> createState() => _AddPaymentMethodScreenState();
}

class _AddPaymentMethodScreenState extends State<AddPaymentMethodScreen> {
  final _formKey = GlobalKey<FormState>();
  final _cardNumberController = TextEditingController();
  final _cardHolderController = TextEditingController();
  final _expiryController = TextEditingController();
  final _cvvController = TextEditingController();
  final _emailController = TextEditingController();
  
  String _selectedPaymentType = 'Credit Card';
  bool _isDefault = false;
  bool _isLoading = false;

  final List<String> _paymentTypes = ['Credit Card', 'Debit Card', 'PayPal'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.getSurfaceColor(context),
      appBar: PlatformAppBar(
        title: 'Add Payment Method',
        backgroundColor: AppConstants.getBackgroundColor(context),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.screenPaddingHorizontal,
          vertical: AppDimensions.screenPaddingVertical,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Payment Type Selection
              Text(
                'Payment Type',
                style: AppTextStyles.subheading.copyWith(                    color : AppConstants.getTextColor(context)
,
                  fontSize: ResponsiveHelper.getResponsiveFontSize(
                    context,
                    mobile: 16,
                    tablet: 18,
                    desktop: 20,
                  ),
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: AppDimensions.spacingSmall),
              
              // Payment Type Cards
              Row(
                children: _paymentTypes.map((type) {
                  final isSelected = _selectedPaymentType == type;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedPaymentType = type),
                      child: Container(
                        margin: EdgeInsets.only(
                          right: type != _paymentTypes.last ? AppDimensions.spacingSmall : 0,
                        ),
                        padding: EdgeInsets.symmetric(
                          vertical: AppDimensions.spacingMedium,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected 
                              ? AppConstants.primaryColor.withOpacity(0.15)
                              : AppConstants.getBackgroundColor(context),
                          borderRadius: BorderRadius.circular(
                            AppConstants.getPlatformBorderRadius(context),
                          ),
                          border: Border.all(
                            color: isSelected 
                                ? AppConstants.primaryColor
                                : AppConstants.getBorderColor(context),
                            width: isSelected ? 2 : 1,
                          ),
                          boxShadow: isSelected ? [
                            BoxShadow(
                              color: AppConstants.primaryColor.withOpacity(0.2),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ] : null,
                        ),
                        child: Column(
                          children: [
                            Icon(
                              type == 'Credit Card' ? Icons.credit_card_rounded : 
                              type == 'Debit Card' ? Icons.payment_rounded : Icons.account_balance_wallet_rounded,
                              color: isSelected 
                                  ? AppConstants.primaryColor
                                  : AppConstants.getTextSecondaryColor(context),
                              size: ResponsiveHelper.getResponsiveIconSize(
                                context,
                                mobile: 24,
                                tablet: 26,
                                desktop: 28,
                              ),
                            ),
                            SizedBox(height: AppDimensions.spacingXSmall),
                            Text(
                              type,
                              style: AppTextStyles.bodyText.copyWith(
                                color: isSelected 
                                    ? AppConstants.primaryColor
                                    : AppConstants.getTextColor(context),
                                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                                fontSize: ResponsiveHelper.getResponsiveFontSize(
                                  context,
                                  mobile: 12,
                                  tablet: 14,
                                  desktop: 16,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              
              SizedBox(height: AppDimensions.spacingLarge),
              
              // Card/PayPal specific fields
              if (_selectedPaymentType != 'PayPal') ..._buildCardFields()
              else ..._buildPayPalFields(),
              
              SizedBox(height: AppDimensions.spacingLarge),
              
              // Set as Default Switch
              Container(
                padding: EdgeInsets.all(AppDimensions.spacingMedium),
                decoration: BoxDecoration(
                  color: AppConstants.getBackgroundColor(context),
                  borderRadius: BorderRadius.circular(
                    AppConstants.getPlatformBorderRadius(context),
                  ),
                  border: Border.all(
                    color: AppConstants.primaryColor.withOpacity(0.2),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppConstants.getDividerColor(context),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(AppDimensions.spacingSmall),
                      decoration: BoxDecoration(
                        color: AppConstants.primaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(
                          AppConstants.getPlatformBorderRadius(context),
                        ),
                      ),
                      child: Icon(
                        Icons.star_rounded,
                        color: AppConstants.primaryColor,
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
                          Text(
                            'Set as Default Payment',
                            style: AppTextStyles.bodyText.copyWith(
                                                  color : AppConstants.getTextColor(context)
,
                              fontWeight: FontWeight.w600,
                              fontSize: ResponsiveHelper.getResponsiveFontSize(
                                context,
                                mobile: 16,
                                tablet: 18,
                                desktop: 20,
                              ),
                            ),
                          ),
                          SizedBox(height: AppDimensions.spacingXSmall / 2),
                          Text(
                            'Use this as your primary payment method',
                            style: AppTextStyles.bodyText.copyWith(
                              color: AppConstants.getTextSecondaryColor(context),
                              fontSize: ResponsiveHelper.getResponsiveFontSize(
                                context,
                                mobile: 14,
                                tablet: 16,
                                desktop: 18,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: _isDefault,
                      onChanged: (value) => setState(() => _isDefault = value),
                      activeColor: AppConstants.primaryColor,
                      activeTrackColor: AppConstants.primaryColor.withOpacity(0.3),
                    ),
                  ],
                ),
              ),
              
              SizedBox(height: AppDimensions.spacingXLarge),
              
              // Save Button
              SizedBox(
                width: double.infinity,
                height: AppDimensions.buttonHeight,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _savePaymentMethod,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppConstants.primaryColor,
                    foregroundColor:AppConstants.getBackgroundColor(context),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        AppConstants.getPlatformBorderRadius(context),
                      ),
                    ),
                    elevation: 2,
                    shadowColor: AppConstants.primaryColor.withOpacity(0.3),
                  ),
                  child: _isLoading
                      ? SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                      : Text(
                          'Save Payment Method',
                          style: AppTextStyles.labelText.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: ResponsiveHelper.getResponsiveFontSize(
                              context,
                              mobile: 16,
                              tablet: 18,
                              desktop: 20,
                            ),
                          ),
                        ),
                ),
              ),
              
              SizedBox(height: AppDimensions.spacingLarge),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildCardFields() {
    return [
      // Card Number
      _buildTextField(
        controller: _cardNumberController,
        label: 'Card Number *',
        hint: '1234 5678 9012 3456',
        icon: Icons.credit_card_rounded,
        keyboardType: TextInputType.number,
        validator: (value) {
          if (value?.isEmpty ?? true) {
            return 'Please enter card number';
          }
          if (value!.replaceAll(' ', '').length < 16) {
            return 'Please enter a valid card number';
          }
          return null;
        },
      ),
      SizedBox(height: AppDimensions.spacingMedium),
      
      // Card Holder Name
      _buildTextField(
        controller: _cardHolderController,
        label: 'Card Holder Name *',
        hint: 'Enter name as on card',
        icon: Icons.person_outline_rounded,
        validator: (value) {
          if (value?.isEmpty ?? true) {
            return 'Please enter card holder name';
          }
          return null;
        },
      ),
      SizedBox(height: AppDimensions.spacingMedium),
      
      // Expiry and CVV Row
      Row(
        children: [
          Expanded(
            child: _buildTextField(
              controller: _expiryController,
              label: 'Expiry Date *',
              hint: 'MM/YY',
              icon: Icons.calendar_today_rounded,
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value?.isEmpty ?? true) {
                  return 'Required';
                }
                return null;
              },
            ),
          ),
          SizedBox(width: AppDimensions.spacingMedium),
          Expanded(
            child: _buildTextField(
              controller: _cvvController,
              label: 'CVV *',
              hint: '123',
              icon: Icons.lock_outline_rounded,
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value?.isEmpty ?? true) {
                  return 'Required';
                }
                return null;
              },
            ),
          ),
        ],
      ),
    ];
  }

  List<Widget> _buildPayPalFields() {
    return [
      _buildTextField(
        controller: _emailController,
        label: 'PayPal Email *',
        hint: 'Enter your PayPal email address',
        icon: Icons.email_outlined,
        keyboardType: TextInputType.emailAddress,
        validator: (value) {
          if (value?.isEmpty ?? true) {
            return 'Please enter PayPal email';
          }
          if (!value!.contains('@')) {
            return 'Please enter a valid email';
          }
          return null;
        },
      ),
    ];
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType? keyboardType,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      style: AppTextStyles.bodyText.copyWith(
                            color : AppConstants.getTextColor(context)
,
        fontSize: ResponsiveHelper.getResponsiveFontSize(
          context,
          mobile: 16,
          tablet: 18,
          desktop: 20,
        ),
      ),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Container(
          margin: EdgeInsets.all(AppDimensions.spacingSmall),
          padding: EdgeInsets.all(AppDimensions.spacingXSmall),
          decoration: BoxDecoration(
            color: AppConstants.primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(
              AppConstants.getPlatformBorderRadius(context),
            ),
          ),
          child: Icon(
            icon,
            color: AppConstants.primaryColor,
            size: ResponsiveHelper.getResponsiveIconSize(
              context,
              mobile: 20,
              tablet: 22,
              desktop: 24,
            ),
          ),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            AppConstants.getPlatformBorderRadius(context),
          ),
          borderSide: BorderSide(
            color: AppConstants.getBorderColor(context),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            AppConstants.getPlatformBorderRadius(context),
          ),
          borderSide: BorderSide(
            color: AppConstants.getBorderColor(context),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            AppConstants.getPlatformBorderRadius(context),
          ),
          borderSide: BorderSide(
            color: AppConstants.primaryColor,
            width: 2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            AppConstants.getPlatformBorderRadius(context),
          ),
          borderSide: BorderSide(
            color: AppConstants.errorColor,
          ),
        ),
        filled: true,
        fillColor: AppConstants.getBackgroundColor(context),
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppDimensions.spacingLarge,
          vertical: AppDimensions.spacingMedium,
        ),
        labelStyle: AppTextStyles.bodyText.copyWith(
          color: AppConstants.getTextSecondaryColor(context),
          fontSize: ResponsiveHelper.getResponsiveFontSize(
            context,
            mobile: 14,
            tablet: 16,
            desktop: 18,
          ),
        ),
        hintStyle: AppTextStyles.bodyText.copyWith(
          color: AppConstants.getTextSecondaryColor(context).withOpacity(0.7),
          fontSize: ResponsiveHelper.getResponsiveFontSize(
            context,
            mobile: 14,
            tablet: 16,
            desktop: 18,
          ),
        ),
      ),
      validator: validator,
    );
  }

  void _savePaymentMethod() async {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() => _isLoading = true);
      
      // Simulate API call
      await Future.delayed(AppConstants.mediumAnimationDuration);
      
      // Create payment method object
      final newPaymentMethod = {
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
        'type': _selectedPaymentType.toLowerCase().replaceAll(' ', '_'),
        'title': _selectedPaymentType == 'PayPal' 
            ? 'PayPal'
            : '$_selectedPaymentType ending in ${_cardNumberController.text.replaceAll(' ', '').substring(_cardNumberController.text.replaceAll(' ', '').length - 4)}',
        'subtitle': _selectedPaymentType == 'PayPal'
            ? _emailController.text.trim()
            : 'Expires ${_expiryController.text.trim()}',
        'icon': _selectedPaymentType == 'PayPal' 
            ? Icons.account_balance_wallet
            : Icons.credit_card,
        'isDefault': _isDefault,
      };
      
      setState(() => _isLoading = false);
      
      if (mounted) {
        // Return the new payment method to the previous screen
        Navigator.pop(context, newPaymentMethod);
      }
    }
  }

  @override
  void dispose() {
    _cardNumberController.dispose();
    _cardHolderController.dispose();
    _expiryController.dispose();
    _cvvController.dispose();
    _emailController.dispose();
    super.dispose();
  }
}