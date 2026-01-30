import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/core/responsive_helper.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';

class EditAddressScreen extends StatefulWidget {
  final Map<String, dynamic> address;
  
  const EditAddressScreen({super.key, required this.address});

  @override
  State<EditAddressScreen> createState() => _EditAddressScreenState();
}

class _EditAddressScreenState extends State<EditAddressScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _addressController;
  late final TextEditingController _cityController;
  late final TextEditingController _stateController;
  late final TextEditingController _postalCodeController;
  late final TextEditingController _landmarkController;
  late final TextEditingController _phoneController;
  
  late String _selectedAddressType;
  late bool _isDefault;
  bool _isLoading = false;

  final List<String> _addressTypes = ['Home', 'Work', 'Other'];

  @override
  void initState() {
    super.initState();
    // Initialize controllers with existing data
    _titleController = TextEditingController(text: widget.address['title'] ?? '');
    _addressController = TextEditingController(text: widget.address['address'] ?? '');
    _cityController = TextEditingController(text: widget.address['city'] ?? '');
    _stateController = TextEditingController(text: widget.address['state'] ?? '');
    _postalCodeController = TextEditingController(text: widget.address['postalCode'] ?? '');
    _landmarkController = TextEditingController(text: widget.address['landmark'] ?? '');
    _phoneController = TextEditingController(text: widget.address['phone'] ?? '');
    _selectedAddressType = widget.address['type'] ?? 'Home';
    _isDefault = widget.address['isDefault'] ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.getSurfaceColor(context),
      appBar: PlatformAppBar(
        title: 'Edit Address',
        backgroundColor: AppConstants.getBackgroundColor(context),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(AppDimensions.spacingMedium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Address Type Selection
              Text(
                'Address Type',
                style: AppTextStyles.labelText.copyWith(
                  fontWeight: FontWeight.w600,
                  color : AppConstants.getTextColor(context),
                ),
              ),
              SizedBox(height: AppDimensions.spacingSmall),
              Row(
                children: _addressTypes.map((type) {
                  final isSelected = _selectedAddressType == type;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedAddressType = type),
                      child: Container(
                        margin: EdgeInsets.only(
                          right: type != _addressTypes.last ? AppDimensions.spacingSmall : 0,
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
                                : Colors.grey.withOpacity(0.3),
                            width: isSelected ? 2 : 1,
                          ),
                        ),
                        child: Column(
                          children: [
                            Icon(
                              _getAddressIcon(type),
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
              
              // Form Fields
              _buildTextField(
                controller: _titleController,
                label: 'Address Title *',
                hint: 'e.g., Home, Office',
                icon: Icons.label_outline,
                validator: (value) {
                  if (value?.isEmpty ?? true) {
                    return 'Please enter address title';
                  }
                  return null;
                },
              ),
              
              SizedBox(height: AppDimensions.spacingMedium),
              
              _buildTextField(
                controller: _addressController,
                label: 'Street Address *',
                hint: 'Enter your street address',
                icon: Icons.location_on_outlined,
                maxLines: 2,
                validator: (value) {
                  if (value?.isEmpty ?? true) {
                    return 'Please enter street address';
                  }
                  return null;
                },
              ),
              
              SizedBox(height: AppDimensions.spacingMedium),
              
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _cityController,
                      label: 'City *',
                      hint: 'Enter city',
                      icon: Icons.location_city_outlined,
                      validator: (value) {
                        if (value?.isEmpty ?? true) {
                          return 'Please enter city';
                        }
                        return null;
                      },
                    ),
                  ),
                  SizedBox(width: AppDimensions.spacingMedium),
                  Expanded(
                    child: _buildTextField(
                      controller: _stateController,
                      label: 'State *',
                      hint: 'Enter state',
                      icon: Icons.map_outlined,
                      validator: (value) {
                        if (value?.isEmpty ?? true) {
                          return 'Please enter state';
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              
              SizedBox(height: AppDimensions.spacingMedium),
              
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _postalCodeController,
                      label: 'Postal Code *',
                      hint: 'Enter postal code',
                      icon: Icons.local_post_office_outlined,
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value?.isEmpty ?? true) {
                          return 'Please enter postal code';
                        }
                        return null;
                      },
                    ),
                  ),
                  SizedBox(width: AppDimensions.spacingMedium),
                  Expanded(
                    child: _buildTextField(
                      controller: _phoneController,
                      label: 'Phone Number *',
                      hint: 'Enter phone number',
                      icon: Icons.phone_outlined,
                      keyboardType: TextInputType.phone,
                      validator: (value) {
                        if (value?.isEmpty ?? true) {
                          return 'Please enter phone number';
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              
              SizedBox(height: AppDimensions.spacingMedium),
              
              _buildTextField(
                controller: _landmarkController,
                label: 'Landmark (Optional)',
                hint: 'Enter nearby landmark',
                icon: Icons.place_outlined,
              ),
              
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
                            'Set as Default Address',
                            style: AppTextStyles.labelText.copyWith(
                              color: AppConstants.getTextColor(context),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            'Use this address as your primary delivery location',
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
                  onPressed: _isLoading ? null : _updateAddress,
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
                          'Update Address',
                          style: AppTextStyles.labelText.copyWith(
                            color: AppConstants.getBackgroundColor(context),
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

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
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

  IconData _getAddressIcon(String type) {
    switch (type.toLowerCase()) {
      case 'home':
        return Icons.home_rounded;
      case 'work':
        return Icons.work_rounded;
      default:
        return Icons.location_on_rounded;
    }
  }

  void _updateAddress() async {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() => _isLoading = true);
      
      // Simulate API call
      await Future.delayed(AppConstants.mediumAnimationDuration);
      
      // Create updated address object
      final updatedAddress = {
        'id': widget.address['id'],
        'type': _selectedAddressType,
        'title': _titleController.text.trim(),
        'address': _addressController.text.trim(),
        'city': _cityController.text.trim(),
        'state': _stateController.text.trim(),
        'postalCode': _postalCodeController.text.trim(),
        'landmark': _landmarkController.text.trim(),
        'phone': _phoneController.text.trim(),
        'isDefault': _isDefault,
      };
      
      setState(() => _isLoading = false);
      
      if (mounted) {
        // Return the updated address to the previous screen
        Navigator.pop(context, updatedAddress);
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _postalCodeController.dispose();
    _landmarkController.dispose();
    _phoneController.dispose();
    super.dispose();
  }
}