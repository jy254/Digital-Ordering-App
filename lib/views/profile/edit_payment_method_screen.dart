import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/core/responsive_helper.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';

class EditPaymentMethodScreen extends StatefulWidget {
  final Map<String, dynamic> paymentMethod;
  
  const EditPaymentMethodScreen({super.key, required this.paymentMethod});

  @override
  State<EditPaymentMethodScreen> createState() => _EditPaymentMethodScreenState();
}

class _EditPaymentMethodScreenState extends State<EditPaymentMethodScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _cardNumberController;
  late final TextEditingController _cardHolderController;
  late final TextEditingController _expiryController;
  late final TextEditingController _cvvController;
  late final TextEditingController _emailController;
  
  late String _selectedPaymentType;
  late bool _isDefault;
  bool _isLoading = false;

  final List<String> _paymentTypes = ['Credit Card', 'Debit Card', 'PayPal'];

  @override
  void initState() {
    super.initState();
    // Initialize controllers with existing data
    _selectedPaymentType = _getPaymentTypeFromMethod(widget.paymentMethod);
    _isDefault = widget.paymentMethod['isDefault'] ?? false;
    
    if (_selectedPaymentType == 'PayPal') {
      _emailController = TextEditingController(text: widget.paymentMethod['subtitle'] ?? '');
      _cardNumberController = TextEditingController();
      _cardHolderController = TextEditingController();
      _expiryController = TextEditingController();
      _cvvController = TextEditingController();
    } else {
      _emailController = TextEditingController();
      // Extract card info from title and subtitle
      String cardNumber = _extractCardNumber(widget.paymentMethod['title'] ?? '');
      String expiry = _extractExpiry(widget.paymentMethod['subtitle'] ?? '');
      
      _cardNumberController = TextEditingController(text: cardNumber);
      _cardHolderController = TextEditingController(text: 'John Doe'); // Default placeholder
      _expiryController = TextEditingController(text: expiry);
      _cvvController = TextEditingController();
    }
  }

  String _getPaymentTypeFromMethod(Map<String, dynamic> method) {
    String type = method['type'] ?? 'card';
    if (type == 'paypal') return 'PayPal';
    return 'Credit Card'; // Default to credit card
  }

  String _extractCardNumber(String title) {
    // Extract last 4 digits from title like "Visa ending in 1234"
    RegExp regExp = RegExp(r'\d{4}');
    Match? match = regExp.firstMatch(title);
    return match != null ? '**** **** **** ${match.group(0)}' : '';
  }

  String _extractExpiry(String subtitle) {
    // Extract expiry from subtitle like "Expires 12/25"
    RegExp regExp = RegExp(r'\d{2}/\d{2}');
    Match? match = regExp.firstMatch(subtitle);
    return match?.group(0) ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.getSurfaceColor(context),
      appBar: PlatformAppBar(
        title: 'Edit Payment Method',
        backgroundColor: AppConstants.getBackgroundColor(context),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(AppDimensions.spacingMedium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Payment Type Selection
              Text(
                'Payment Type',
                style: AppTextStyles.labelText.copyWith(
                                      color : AppConstants.getTextColor(context)
,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: AppDimensions.spacingSmall),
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
                        ),
                        child: Column(
                          children: [
                            Icon(
                              _getPaymentIcon(type),
                              color: isSelected 
                                  ? AppConstants.primaryColor
                                  : AppConstants.getTextSecondaryColor(context),
                              size: 24,
                            ),
                            SizedBox(height: AppDimensions.spacingSmall),
                            Text(
                              type,
                              style: AppTextStyles.bodyText.copyWith(
                                color: isSelected 
                                    ? AppConstants.primaryColor
                                    : AppConstants.getTextSecondaryColor(context),
                                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                                fontSize: 12,
                              ),
                              textAlign: TextAlign.center,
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
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.star_outline_rounded,
                      color: AppConstants.primaryColor,
                    ),
                    SizedBox(width: AppDimensions.spacingMedium),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Set as Default Payment Method',
                            style: AppTextStyles.labelText.copyWith(
                                                  color : AppConstants.getTextColor(context)
,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            'Use this as your primary payment method',
                            style: AppTextStyles.bodyText.copyWith(
                              color: AppConstants.getTextSecondaryColor(context),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: _isDefault,
                      onChanged: (value) => setState(() => _isDefault = value),
                      activeColor: AppConstants.primaryColor,
                    ),
                  ],
                ),
              ),
              
              SizedBox(height: AppDimensions.spacingXLarge),
              
              // Update Button
              SizedBox(
                width: double.infinity,
                height: AppDimensions.buttonHeight,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _updatePaymentMethod,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppConstants.primaryColor,
                    foregroundColor: AppConstants.getBackgroundColor(context),
                    elevation: 8,
                    shadowColor: AppConstants.primaryColor.withOpacity(0.3),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        AppConstants.getPlatformBorderRadius(context),
                      ),
                    ),
                  ),
                  child: _isLoading
                      ? SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(AppConstants.getBackgroundColor(context)),
                          ),
                        )
                      : Text(
                          'Update Payment Method',
                          style: AppTextStyles.labelText.copyWith(
                                                color : AppConstants.getTextColor(context)
,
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
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildCardFields() {
    return [
      _buildTextField(
        controller: _cardNumberController,
        label: 'Card Number *',
        hint: 'Enter your card number',
        icon: Icons.credit_card_outlined,
        keyboardType: TextInputType.number,
        validator: (value) {
          if (value?.isEmpty ?? true) {
            return 'Please enter card number';
          }
          return null;
        },
      ),
      SizedBox(height: AppDimensions.spacingMedium),
      _buildTextField(
        controller: _cardHolderController,
        label: 'Cardholder Name *',
        hint: 'Enter cardholder name',
        icon: Icons.person_outline,
        validator: (value) {
          if (value?.isEmpty ?? true) {
            return 'Please enter cardholder name';
          }
          return null;
        },
      ),
      SizedBox(height: AppDimensions.spacingMedium),
      Row(
        children: [
          Expanded(
            child: _buildTextField(
              controller: _expiryController,
              label: 'Expiry Date *',
              hint: 'MM/YY',
              icon: Icons.calendar_today_outlined,
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value?.isEmpty ?? true) {
                  return 'Please enter expiry date';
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
              hint: 'CVV',
              icon: Icons.lock_outline,
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value?.isEmpty ?? true) {
                  return 'Please enter CVV';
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
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(
          icon,
          color: AppConstants.primaryColor,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            AppConstants.getPlatformBorderRadius(context),
          ),
          borderSide: BorderSide(
            color: Colors.grey.withOpacity(0.3),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            AppConstants.getPlatformBorderRadius(context),
          ),
          borderSide: BorderSide(
            color: Colors.grey.withOpacity(0.3),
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
      ),
      validator: validator,
    );
  }

  IconData _getPaymentIcon(String type) {
    switch (type.toLowerCase()) {
      case 'credit card':
      case 'debit card':
        return Icons.credit_card_rounded;
      case 'paypal':
        return Icons.account_balance_wallet_rounded;
      default:
        return Icons.payment_rounded;
    }
  }

  void _updatePaymentMethod() async {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() => _isLoading = true);
      
      // Simulate API call
      await Future.delayed(AppConstants.mediumAnimationDuration);
      
      // Create updated payment method object
      final updatedPaymentMethod = {
        'id': widget.paymentMethod['id'],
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
        // Return the updated payment method to the previous screen
        Navigator.pop(context, updatedPaymentMethod);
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