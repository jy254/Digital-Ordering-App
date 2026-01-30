import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';
import 'package:vag2_app/services/navigation_service.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/views/auth/merchant_registration_form.dart';
import 'package:vag2_app/widgets/country_picker.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  
  // Add merchant-specific controllers
  final _businessNameController = TextEditingController();
  final _businessTypeController = TextEditingController();
  final _taxIdController = TextEditingController();
  final _businessStreetController = TextEditingController();
  final _businessCityController = TextEditingController();
  final _businessStateController = TextEditingController();
  final _businessZipController = TextEditingController();
  final _businessCountryController = TextEditingController();

  
  // Add structured address controllers
  final _streetController = TextEditingController();
  final _cityController = TextEditingController();
  final _stateController = TextEditingController();
  final _zipController = TextEditingController();
  final _countryController = TextEditingController();
  
  // Add the selected country variable
  Map<String, dynamic> _selectedCountry = {
    'name': 'United States',
    'code': '+1',
    'flag': '🇺🇸'
  };

  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _agreedToTerms = false;
  bool _showTermsError = false;
  
  String _selectedUserType = 'customer'; // Add this to track selection
  
  
  
  // Error messages
  String? _emailError;
  String? _passwordError;
  String? _confirmPasswordError;
  String? _phoneError;
  // String? _addressError;
  
  // Add merchant-specific error states
  String? _businessNameError;
  String? _businessTypeError;
  String? _taxIdError;
  String? _businessStreetError;
  String? _businessCityError;
  String? _businessStateError;
  String? _businessZipError;
  String? _businessCountryError;
  
  // Add structured address error states
  String? _streetError;
  String? _cityError;
  String? _stateError;
  String? _zipError;
  String? _countryError;
  
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    
    // Dispose merchant controllers
    _businessNameController.dispose();
    _businessTypeController.dispose();
    _taxIdController.dispose();
    _businessStreetController.dispose();
    _businessCityController.dispose();
    _businessStateController.dispose();
    _businessZipController.dispose();
    _businessCountryController.dispose();
    
    
    // Dispose address controllers
    _streetController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _zipController.dispose();
    _countryController.dispose();
    
    super.dispose();
  }

  void _togglePasswordVisibility() {
    setState(() {
      _obscurePassword = !_obscurePassword;
    });
  }

  void _toggleConfirmPasswordVisibility() {
    setState(() {
      _obscureConfirmPassword = !_obscureConfirmPassword;
    });
  }

  void _toggleUserType(String userType) {
    setState(() {
      _selectedUserType = userType;
    });
  }

  bool _validateInputs() {
    bool isValid = true;
    
    // Validate email
    if (_emailController.text.isEmpty) {
      setState(() {
        _emailError = 'Please enter your email';
      });
      isValid = false;
    } else if (!_emailController.text.contains('@')) {
      setState(() {
        _emailError = 'Please enter a valid email';
      });
      isValid = false;
    } else {
      setState(() {
        _emailError = null;
      });
    }
    
    // Validate password
    if (_passwordController.text.isEmpty) {
      setState(() {
        _passwordError = 'Please enter a password';
      });
      isValid = false;
    } else if (_passwordController.text.length < 6) {
      setState(() {
        _passwordError = 'Password must be at least 6 characters';
      });
      isValid = false;
    } else {
      setState(() {
        _passwordError = null;
      });
    }
    
    // Validate confirm password
    if (_confirmPasswordController.text.isEmpty) {
      setState(() {
        _confirmPasswordError = 'Please confirm your password';
      });
      isValid = false;
    } else if (_confirmPasswordController.text != _passwordController.text) {
      setState(() {
        _confirmPasswordError = 'Passwords do not match';
      });
      isValid = false;
    } else {
      setState(() {
        _confirmPasswordError = null;
      });
    }
    
    if (_selectedUserType == 'customer') {
      // Customer-specific validation
      // Validate phone
      if (_phoneController.text.isEmpty) {
        setState(() {
          _phoneError = 'Please enter your phone number';
        });
        isValid = false;
      } else {
        setState(() {
          _phoneError = null;
        });
      }
      
      // Validate street address
      if (_streetController.text.isEmpty) {
        setState(() {
          _streetError = 'Please enter your street address';
        });
        isValid = false;
      } else {
        setState(() {
          _streetError = null;
        });
      }
      
      // Validate city
      if (_cityController.text.isEmpty) {
        setState(() {
          _cityError = 'Please enter your city';
        });
        isValid = false;
      } else {
        setState(() {
          _cityError = null;
        });
      }
      
      // Validate state
      if (_stateController.text.isEmpty) {
        setState(() {
          _stateError = 'Please enter your state/province';
        });
        isValid = false;
      } else {
        setState(() {
          _stateError = null;
        });
      }
      
      // Validate ZIP code
      if (_zipController.text.isEmpty) {
        setState(() {
          _zipError = 'Please enter your ZIP/postal code';
        });
        isValid = false;
      } else {
        setState(() {
          _zipError = null;
        });
      }
    } else {
      // Merchant-specific validation
      // Validate business name
      if (_businessNameController.text.isEmpty) {
        setState(() {
          _businessNameError = 'Please enter your business name';
        });
        isValid = false;
      } else {
        setState(() {
          _businessNameError = null;
        });
      }
      
      // Validate business type
      if (_businessTypeController.text.isEmpty) {
        setState(() {
          _businessTypeError = 'Please enter your business type';
        });
        isValid = false;
      } else {
        setState(() {
          _businessTypeError = null;
        });
      }
      
      // Validate tax ID
      if (_taxIdController.text.isEmpty) {
        setState(() {
          _taxIdError = 'Please enter your tax ID number';
        });
        isValid = false;
      } else {
        setState(() {
          _taxIdError = null;
        });
      }
      
      // Validate phone
      if (_phoneController.text.isEmpty) {
        setState(() {
          _phoneError = 'Please enter your phone number';
        });
        isValid = false;
      } else {
        setState(() {
          _phoneError = null;
        });
      }
      
       // Validate business street address
      if (_businessStreetController.text.isEmpty) {
        setState(() {
          _businessStreetError = 'Please enter your business street address';
        });
        isValid = false;
      } else {
        setState(() {
          _businessStreetError = null;
        });
      }
      
      // Validate business city
      if (_businessCityController.text.isEmpty) {
        setState(() {
          _businessCityError = 'Please enter your business city';
        });
        isValid = false;
      } else {
        setState(() {
          _businessCityError = null;
        });
      }
      
      // Validate business state
      if (_businessStateController.text.isEmpty) {
        setState(() {
          _businessStateError = 'Please enter your business state/province';
        });
        isValid = false;
      } else {
        setState(() {
          _businessStateError = null;
        });
      }
      
      // Validate business ZIP code
      if (_businessZipController.text.isEmpty) {
        setState(() {
          _businessZipError = 'Please enter your business ZIP/postal code';
        });
        isValid = false;
      } else {
        setState(() {
          _businessZipError = null;
        });
      }
      
      // Validate business country
      if (_businessCountryController.text.isEmpty) {
        setState(() {
          _businessCountryError = 'Please enter your business country';
        });
        isValid = false;
      } else {
        setState(() {
          _businessCountryError = null;
        });
      }
      // Validate country
      if (_countryController.text.isEmpty) {
        setState(() {
          _countryError = 'Please enter your country';
        });
        isValid = false;
      } else {
        setState(() {
          _countryError = null;
        });
      }
    }
    
    // Validate terms agreement
    if (!_agreedToTerms) {
      setState(() {
        _showTermsError = true;
      });
      isValid = false;
    } else {
      setState(() {
        _showTermsError = false;
      });
    }
    
    return isValid;
  }

  Future<void> _register() async {
    if (_validateInputs()) {
      setState(() {
        _isLoading = true;
      });

      try {
        // Simulate network delay
        await Future.delayed(const Duration(seconds: 2));

        // Create user data based on user type
        final userData = {
          'email': _emailController.text,
          'userType': _selectedUserType,
        };
        
        if (_selectedUserType == 'customer') {
          userData['phone'] = _phoneController.text;
          // Combine address fields into a formatted address
          userData['address'] = [
            _streetController.text,
            _cityController.text,
            _stateController.text,
            _zipController.text,
            _countryController.text,
          ].join(', ');
        } else {
         userData['businessName'] = _businessNameController.text;
          userData['businessType'] = _businessTypeController.text;
          userData['taxId'] = _taxIdController.text;
          userData['phone'] = _phoneController.text;
          // Combine business address fields into a formatted address
          userData['businessAddress'] = [
            _businessStreetController.text,
            _businessCityController.text,
            _businessStateController.text,
            _businessZipController.text,
            _businessCountryController.text,
          ].join(', ');
        }

        if (mounted) {
          setState(() {
            _isLoading = false;
          });        
          NavigationService().goBack();
        }
      } catch (e) {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
          
          // Show error dialog
          showDialog(
            context: context,
            builder: (context) => PlatformDialog(
              title: 'Registration Error',
              message: 'Failed to register. Please try again.',
              actions: [
                PlatformButton(
                  text: 'OK',
                  onPressed: () => Navigator.pop(context),
                  backgroundColor: AppConstants.primaryColor,
                ),
              ],
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = AppConstants.primaryColor;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.isIOS(context)
          ? CupertinoNavigationBar(
              backgroundColor: AppConstants.backgroundColor,
              border: const Border(bottom: BorderSide.none),
              leading: CupertinoNavigationBarBackButton(
                color: primaryColor,
                onPressed: () => NavigationService().goBack(),
              ),
            )
          : AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              iconTheme: IconThemeData(color: primaryColor),
            ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.screenPaddingHorizontal,
            vertical: AppDimensions.screenPaddingVertical,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header section
                      Center(
                        child: Column(
                          children: [
                            Text(
                              'Create Account',
                              style: AppTextStyles.heading1,
                            ),
                            const SizedBox(height: AppDimensions.spacingXSmall),
                            Text(
                              'Please fill in the details below',
                              style: AppTextStyles.bodyTextGrey,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                      
                      const SizedBox(height: AppDimensions.spacingMedium),
                      
                      // User Type Selection - without the label text
                      Container(
                        padding: EdgeInsets.all(AppDimensions.spacingSmall),
                        decoration: BoxDecoration(
                          color: Colors.grey.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () => _toggleUserType('customer'),
                                child: Container(
                                  padding: EdgeInsets.all(AppDimensions.spacingSmall),
                                  decoration: BoxDecoration(
                                    color: _selectedUserType == 'customer'
                                        ? AppConstants.primaryColor.withOpacity(0.1)
                                        : Colors.white,
                                    borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
                                    border: Border.all(
                                      color: _selectedUserType == 'customer'
                                          ? AppConstants.primaryColor
                                          : Colors.grey.withOpacity(0.3),
                                    ),
                                  ),
                                  child: Column(
                                    children: [
                                      Icon(
                                        Icons.person,
                                        color: _selectedUserType == 'customer'
                                            ? AppConstants.primaryColor
                                            : Colors.grey,
                                      ),
                                      const SizedBox(height: AppDimensions.spacingXSmall),
                                      Text(
                                        'Customer',
                                        style: TextStyle(
                                          color: _selectedUserType == 'customer'
                                              ? AppConstants.primaryColor
                                              : Colors.grey,
                                          fontWeight: _selectedUserType == 'customer'
                                              ? FontWeight.bold
                                              : FontWeight.normal,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: AppDimensions.spacingSmall),
                            Expanded(
                              child: GestureDetector(
                                onTap: () => _toggleUserType('merchant'),
                                child: Container(
                                  padding: EdgeInsets.all(AppDimensions.spacingSmall),
                                  decoration: BoxDecoration(
                                    color: _selectedUserType == 'merchant'
                                        ? AppConstants.primaryColor.withOpacity(0.1)
                                        : Colors.white,
                                    borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
                                    border: Border.all(
                                      color: _selectedUserType == 'merchant'
                                          ? AppConstants.primaryColor
                                          : Colors.grey.withOpacity(0.3),
                                    ),
                                  ),
                                  child: Column(
                                    children: [
                                      Icon(
                                        Icons.store,
                                        color: _selectedUserType == 'merchant'
                                            ? AppConstants.primaryColor
                                            : Colors.grey,
                                      ),
                                      const SizedBox(height: AppDimensions.spacingXSmall),
                                      Text(
                                        'Merchant',
                                        style: TextStyle(
                                          color: _selectedUserType == 'merchant'
                                              ? AppConstants.primaryColor
                                              : Colors.grey,
                                          fontWeight: _selectedUserType == 'merchant'
                                              ? FontWeight.bold
                                              : FontWeight.normal,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      const SizedBox(height: AppDimensions.spacingLarge),
                      
                      // Email field
                      Text(
                        'Email Address',
                        style: AppTextStyles.labelText,
                      ),
                      const SizedBox(height: AppDimensions.spacingXSmall),
                      PlatformTextField(
                        controller: _emailController,
                        placeholder: 'Example@domain.com',
                        keyboardType: TextInputType.emailAddress,
                        errorText: _emailError,
                      ),
                      
                      const SizedBox(height: AppDimensions.spacingMedium),
                      
                      // Password field
                      Text(
                        'Password',
                        style: AppTextStyles.labelText,
                      ),
                      const SizedBox(height: AppDimensions.spacingXSmall),
                      PlatformTextField(
                        controller: _passwordController,
                        placeholder: 'Enter Password',
                        obscureText: _obscurePassword,
                        suffixIcon: _obscurePassword 
                            ? Icons.visibility_off_outlined 
                            : Icons.visibility_outlined,
                        onSuffixIconPressed: _togglePasswordVisibility,
                        errorText: _passwordError,
                      ),
                      
                      const SizedBox(height: AppDimensions.spacingMedium),
                      
                      // Confirm Password field
                      Text(
                        'Confirm Password',
                        style: AppTextStyles.labelText,
                      ),
                      const SizedBox(height: AppDimensions.spacingXSmall),
                      PlatformTextField(
                        controller: _confirmPasswordController,
                        placeholder: 'Reenter Password',
                        obscureText: _obscureConfirmPassword,
                        suffixIcon: _obscureConfirmPassword 
                            ? Icons.visibility_off_outlined 
                            : Icons.visibility_outlined,
                        onSuffixIconPressed: _toggleConfirmPasswordVisibility,
                        errorText: _confirmPasswordError,
                      ),
                      
                      const SizedBox(height: AppDimensions.spacingMedium),
                      
                      // Conditional form fields based on user type
                      if (_selectedUserType == 'customer') ...[
                        // Phone field
                        Text(
                          'Phone Number',
                          style: AppTextStyles.labelText,
                        ),
                        const SizedBox(height: AppDimensions.spacingXSmall),
                        Row(crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          //Country code dropdown
                          CountryPicker(
                            selectedCountry: _selectedCountry, 
                            onCountrySelect: (Map<String, dynamic> country) {
                              setState(() {
                                _selectedCountry = country;
                              });
                            },
                          ),
                          Expanded(
                            child: PlatformTextField(
                              controller: _phoneController,
                              placeholder: 'Your number',
                              keyboardType: TextInputType.phone,
                              errorText: _phoneError,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: AppDimensions.spacingMedium),
                        
                        // Address field
                        Text(
                          'Address',
                          style: AppTextStyles.labelText,
                        ),
                        const SizedBox(height: AppDimensions.spacingXSmall),
                        Column(
                          children: [
                            PlatformTextField(
                              controller: _streetController,
                              placeholder: 'Street Address',
                              errorText: _streetError,
                            ),
                            const SizedBox(height: AppDimensions.spacingSmall),
                            Row(
                              children: [
                                Expanded(
                                  child: PlatformTextField(
                                    controller: _cityController,
                                    placeholder: 'City',
                                    errorText: _cityError,
                                  ),
                                ),
                                const SizedBox(width: AppDimensions.spacingSmall),
                                Expanded(
                                  child: PlatformTextField(
                                    controller: _stateController,
                                    placeholder: 'State/Province',
                                    errorText: _stateError,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppDimensions.spacingSmall),
                            Row(
                              children: [
                                Expanded(
                                  child: PlatformTextField(
                                    controller: _zipController,
                                    placeholder: 'ZIP/Postal Code',
                                    keyboardType: TextInputType.number,
                                    errorText: _zipError,
                                  ),
                                ),
                                const SizedBox(width: AppDimensions.spacingSmall),
                                Expanded(
                                  child: PlatformTextField(
                                    controller: _countryController,
                                    placeholder: 'Country',
                                    errorText: _countryError,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ] else ...[
                        // Business Name field
                        // In the merchant registration form section
                        MerchantRegistrationForm(
                          businessNameController: _businessNameController,
                          businessTypeController: _businessTypeController,
                          taxIdController: _taxIdController,
                          phoneController: _phoneController,
                          businessStreetController: _businessStreetController,
                          businessCityController: _businessCityController,
                          businessStateController: _businessStateController,
                          businessZipController: _businessZipController,
                          businessCountryController: _businessCountryController,
                          businessNameError: _businessNameError,
                          businessTypeError: _businessTypeError,
                          taxIdError: _taxIdError,
                          phoneError: _phoneError,
                          businessStreetError: _businessStreetError,
                          businessCityError: _businessCityError,
                          businessStateError: _businessStateError,
                          businessZipError: _businessZipError,
                          businessCountryError: _businessCountryError,
                          selectedCountry: _selectedCountry,
                          onCountrySelect: (Map<String, dynamic> country) {
                            setState(() {
                              _selectedCountry = country;
                            });
                          },
                        ),
                      ],
                        
                        
                      const SizedBox(height: AppDimensions.spacingLarge),
                      
                      // Add Terms and Conditions checkbox
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            width: 24,
                            height: 24,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(
                                color: _agreedToTerms 
                                    ? AppConstants.primaryColor 
                                    : Colors.grey.withOpacity(0.5),
                                width: 1.5,
                              ),
                              color: _agreedToTerms 
                                  ? AppConstants.primaryColor 
                                  : Colors.white,
                            ),
                            child: InkWell(
                              onTap: () {
                                setState(() {
                                  _agreedToTerms = !_agreedToTerms;
                                });
                              },
                              child: _agreedToTerms
                                  ? const Icon(
                                      Icons.check,
                                      size: 18,
                                      color: Colors.white,
                                    )
                                  : null,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  _agreedToTerms = !_agreedToTerms;
                                });
                              },
                              child: Text(
                                'I agree to the Terms and Conditions and Privacy Policy',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[700],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      if(_showTermsError)
                      Container(
                        margin: EdgeInsets.only(top: 8),
                        padding: EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          Icon(
                            Icons.error_outline,
                            color: Colors.red, size: 18),
                            SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'Please agree to the Terms and Conditions',
                                style: TextStyle(
                                  color: Colors.red,
                                  fontSize: 12),
                                ),
                              ),
                          
                        ],
                      ),
                      ),
                      
                      // Register button
                      const SizedBox(height: AppDimensions.spacingMedium),
                      SizedBox(
                        width: double.infinity,
                        height: AppDimensions.buttonHeight,
                        child: PlatformButton(
                          text: 'Register',
                          onPressed: _register,
                          isLoading: _isLoading,
                          backgroundColor: AppConstants.primaryColor,
                        ),
                      ),
                      
                      
                      const SizedBox(height: AppDimensions.spacingMedium),
                      
                      // Login link
                      Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Already have an account? ",
                              style: AppTextStyles.bodyTextGrey,
                            ),
                            GestureDetector(
                              onTap: () {
                                NavigationService().goBack();
                              },
                              child: Text(
                                'Login',
                                style: AppTextStyles.bodyTextLink.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


