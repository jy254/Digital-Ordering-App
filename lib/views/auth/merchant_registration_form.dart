import 'package:flutter/material.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';
import 'package:vag2_app/widgets/country_picker.dart';

class MerchantRegistrationForm extends StatefulWidget {
  final TextEditingController businessNameController;
  final TextEditingController businessTypeController;
  final TextEditingController taxIdController;
  final TextEditingController phoneController;
  // Remove this single address controller
  // final TextEditingController businessAddressController;
  
  // Add structured address controllers
  final TextEditingController businessStreetController;
  final TextEditingController businessCityController;
  final TextEditingController businessStateController;
  final TextEditingController businessZipController;
  final TextEditingController businessCountryController;
  
  final String? businessNameError;
  final String? businessTypeError;
  final String? taxIdError;
  final String? phoneError;
  // Remove this single address error
  // final String? businessAddressError;
  
  // Add structured address errors
  final String? businessStreetError;
  final String? businessCityError;
  final String? businessStateError;
  final String? businessZipError;
  final String? businessCountryError;
  
  final Map<String, dynamic> selectedCountry;
  final Function(Map<String, dynamic>) onCountrySelect;

  const MerchantRegistrationForm({
    super.key,
    required this.businessNameController,
    required this.businessTypeController,
    required this.taxIdController,
    required this.phoneController,
    
    // Add these
    required this.businessStreetController,
    required this.businessCityController,
    required this.businessStateController,
    required this.businessZipController,
    required this.businessCountryController,
    
    this.businessNameError,
    this.businessTypeError,
    this.taxIdError,
    this.phoneError,
    
    // Add these
    this.businessStreetError,
    this.businessCityError,
    this.businessStateError,
    this.businessZipError,
    this.businessCountryError,
    
    required this.selectedCountry,
    required this.onCountrySelect,
  });

  @override
  State<MerchantRegistrationForm> createState() => _MerchantRegistrationFormState();
}

class _MerchantRegistrationFormState extends State<MerchantRegistrationForm> {  
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Business Name field
        Text(
          'Business Name',
          style: AppTextStyles.labelText,
        ),
        const SizedBox(height: AppDimensions.spacingXSmall),
        PlatformTextField(
          controller: widget.businessNameController,
          placeholder: 'Your Business Name',
          keyboardType: TextInputType.text,
          errorText: widget.businessNameError,
        ),
        
        const SizedBox(height: AppDimensions.spacingMedium),
        
        // Business Type field
        Text(
          'Business Type',
          style: AppTextStyles.labelText,
        ),
        const SizedBox(height: AppDimensions.spacingXSmall),
        PlatformTextField(
          controller: widget.businessTypeController,
          placeholder: 'e.g. Retail, Wholesale, Manufacturing',
          keyboardType: TextInputType.text,
          errorText: widget.businessTypeError,
        ),
        
        const SizedBox(height: AppDimensions.spacingMedium),
        
        // Tax ID field
        Text(
          'Tax ID / Business Registration',
          style: AppTextStyles.labelText,
        ),
        const SizedBox(height: AppDimensions.spacingXSmall),
        PlatformTextField(
          controller: widget.taxIdController,
          placeholder: 'Enter your tax ID number',
          keyboardType: TextInputType.text,
          errorText: widget.taxIdError,
        ),
        
        const SizedBox(height: AppDimensions.spacingMedium),
        
        // Phone Number field
        Text(
          'Phone Number',
          style: AppTextStyles.labelText,
        ),
        const SizedBox(height: AppDimensions.spacingXSmall),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Country code selector - now using the CountryPicker widget
            CountryPicker(
              selectedCountry: widget.selectedCountry,
              onCountrySelect: widget.onCountrySelect,
            ),
            
            // Phone number input
            Expanded(
              child: PlatformTextField(
                controller: widget.phoneController,
                placeholder: 'Your Phone Number',
                keyboardType: TextInputType.phone,
                errorText: widget.phoneError,
              ),
            ),
          ],
        ),
        
        const SizedBox(height: AppDimensions.spacingMedium),
        
        // Business Address field
        Text(
          'Business Address',
          style: AppTextStyles.labelText,
        ),
        const SizedBox(height: AppDimensions.spacingXSmall),
        Column(
          children: [
            PlatformTextField(
              controller: widget.businessStreetController,
              placeholder: 'Street Address',
              errorText: widget.businessStreetError,
            ),
            const SizedBox(height: AppDimensions.spacingSmall),
            Row(
              children: [
                Expanded(
                  child: PlatformTextField(
                    controller: widget.businessCityController,
                    placeholder: 'City',
                    errorText: widget.businessCityError,
                  ),
                ),
                const SizedBox(width: AppDimensions.spacingSmall),
                Expanded(
                  child: PlatformTextField(
                    controller: widget.businessStateController,
                    placeholder: 'State/Province',
                    errorText: widget.businessStateError,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.spacingSmall),
            Row(
              children: [
                Expanded(
                  child: PlatformTextField(
                    controller: widget.businessZipController,
                    placeholder: 'ZIP/Postal Code',
                    keyboardType: TextInputType.number,
                    errorText: widget.businessZipError,
                  ),
                ),
                const SizedBox(width: AppDimensions.spacingSmall),
                Expanded(
                  child: PlatformTextField(
                    controller: widget.businessCountryController,
                    placeholder: 'Country',
                    errorText: widget.businessCountryError,
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}