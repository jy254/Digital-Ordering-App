import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/core/responsive_helper.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';

class AddAddressScreen extends StatefulWidget {
  const AddAddressScreen({super.key});

  @override
  State<AddAddressScreen> createState() => _AddAddressScreenState();
}

class _AddAddressScreenState extends State<AddAddressScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  final _stateController = TextEditingController();
  final _postalCodeController = TextEditingController();
  final _landmarkController = TextEditingController();
  final _phoneController = TextEditingController();
  
  String _selectedAddressType = 'Home';
  bool _isDefault = false;
  bool _isLoading = false;

  final List<String> _addressTypes = ['Home', 'Work', 'Other'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.getSurfaceColor(context),
      appBar: PlatformAppBar(
        title: 'Add New Address',
        backgroundColor: AppConstants.getBackgroundColor(context),
        // actions: [
        //   TextButton(
        //     onPressed: _isLoading ? null : _saveAddress,
        //     child: Text(
        //       'Save',
        //       style: AppTextStyles.labelText.copyWith(
        //         color: AppConstants.primaryColor,
        //         fontWeight: FontWeight.w600,
        //         fontSize: ResponsiveHelper.getResponsiveFontSize(
        //           context,
        //           mobile: 16,
        //           tablet: 18,
        //           desktop: 20,
        //         ),
        //       ),
        //     ),
        //   ),
        // ],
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
             // Address Type Selection
              Text(
                'Address Type',
                style: AppTextStyles.subheading.copyWith(
                                      color : AppConstants.getTextColor(context)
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
              
              // Address Type Cards
              Row(
                children: _addressTypes.map((type) {
                  final isSelected = _selectedAddressType == type;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedAddressType = type),
                      child: AnimatedContainer(
                        duration: AppConstants.shortAnimationDuration,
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
                              type == 'Home' ? Icons.home_rounded : 
                              type == 'Work' ? Icons.work_rounded : Icons.location_on_rounded,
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
                                  mobile: 14,
                                  tablet: 16,
                                  desktop: 18,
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
              
              // Custom Title (if Other is selected)
              if (_selectedAddressType == 'Other') ...[
                _buildTextField(
                  controller: _titleController,
                  label: 'Address Title',
                  hint: 'e.g., Friend\'s House, Gym, etc.',
                  icon: Icons.label_outline_rounded,
                  validator: (value) {
                    if (_selectedAddressType == 'Other' && (value?.isEmpty ?? true)) {
                      return 'Please enter address title';
                    }
                    return null;
                  },
                ),
                SizedBox(height: AppDimensions.spacingMedium),
              ],
              
              // Street Address
              _buildTextField(
                controller: _addressController,
                label: 'Street Address *',
                hint: 'Enter your complete street address',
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
              
              // City and State Row
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: _buildTextField(
                      controller: _cityController,
                      label: 'City *',
                      hint: 'Enter city',
                      icon: Icons.location_city_outlined,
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
                      controller: _stateController,
                      label: 'State *',
                      hint: 'State',
                      icon: Icons.map_outlined,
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
              SizedBox(height: AppDimensions.spacingMedium),
              
              // Postal Code
              _buildTextField(
                controller: _postalCodeController,
                label: 'Postal Code *',
                hint: 'Enter postal code',
                icon: Icons.markunread_mailbox_outlined,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value?.isEmpty ?? true) {
                    return 'Please enter postal code';
                  }
                  return null;
                },
              ),
              SizedBox(height: AppDimensions.spacingMedium),
              
              // Landmark (Optional)
              _buildTextField(
                controller: _landmarkController,
                label: 'Landmark',
                hint: 'Nearby landmark for easy identification (Optional)',
                icon: Icons.place_outlined,
              ),
              SizedBox(height: AppDimensions.spacingMedium),
              
              // Phone Number
              _buildTextField(
                controller: _phoneController,
                label: 'Phone Number *',
                hint: 'Contact number for delivery',
                icon: Icons.phone_outlined,
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value?.isEmpty ?? true) {
                    return 'Please enter phone number';
                  }
                  return null;
                },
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
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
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
                            'Set as Default Address',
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
                            'Use this address as your primary delivery location',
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
                  onPressed: _isLoading ? null : _saveAddress,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppConstants.primaryColor,
                    foregroundColor: AppConstants.getBackgroundColor(context),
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
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Icon(
                            //   Icons.save_rounded,
                            //   size: ResponsiveHelper.getResponsiveIconSize(
                            //     context,
                            //     mobile: 20,
                            //     tablet: 22,
                            //     desktop: 24,
                            //   ),
                            // ),
                            // SizedBox(width: AppDimensions.spacingSmall),
                            Text(
                              'Save Address',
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
                          ],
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
        color: AppConstants.getTextColor(context),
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

  void _saveAddress() async {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() => _isLoading = true);
      
      // Simulate API call
      await Future.delayed(AppConstants.mediumAnimationDuration);
      
      // Create address object
      final newAddress = {
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
        'title': _selectedAddressType == 'Other' 
            ? _titleController.text.trim()
            : _selectedAddressType,
        'address': _addressController.text.trim(),
        'city': '${_cityController.text.trim()}, ${_stateController.text.trim()} ${_postalCodeController.text.trim()}',
        'landmark': _landmarkController.text.trim(),
        'phone': _phoneController.text.trim(),
        'isDefault': _isDefault,
      };
      
      setState(() => _isLoading = false);
      
      // Show success message
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                Icon(
                  Icons.check_circle_rounded,
                  color: Colors.white,
                  size: 20,
                ),
                SizedBox(width: AppDimensions.spacingSmall),
                Text(
                  'Address saved successfully!',
                  style: AppTextStyles.bodyText.copyWith(color:AppConstants.getBackgroundColor(context)),
                ),
              ],
            ),
            backgroundColor: AppConstants.successColor,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                AppConstants.getPlatformBorderRadius(context),
              ),
            ),
            duration: AppConstants.mediumAnimationDuration,
          ),
        );
        
        // Return the new address to the previous screen
        Navigator.pop(context, newAddress);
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