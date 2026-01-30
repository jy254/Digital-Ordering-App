import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/dimensions.dart';
// import 'package:vag2_app/core/responsive_helper.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/services/navigation_service.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _subjectController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _sendMessage() async {
    setState(() {
      _isLoading = true;
    });

    // Simulate sending message
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isLoading = false;
    });

    // Show notification
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              Icons.check_circle,
              color: Colors.white,
              size: 20,
            ),
            SizedBox(width: 8),
            Text('Your message has been sent!'),
          ],
        ),
        backgroundColor: AppConstants.successColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: EdgeInsets.all(16),
        duration: Duration(seconds: 3),
        action: SnackBarAction(
          label: 'OK',
          textColor: Colors.white,
          onPressed: () {},
        ),
      ),
    );

    // Clear form
    _nameController.clear();
    _emailController.clear();
    _subjectController.clear();
    _messageController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.getBackgroundColor(context),
      appBar: PlatformAppBar(
        title: 'Contact Us',
        backgroundColor: AppConstants.getBackgroundColor(context),
        foregroundColor: AppConstants.getTextColor(context),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppConstants.getTextColor(context)),
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            } else {
              NavigationService().navigateToHome();
            }
          },
        ),
      ),
// Remove automaticallyImplyLeading as it's not a valid parameter for Scaffold
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            
            
            // Contact Cards with enhanced design
            _buildContactCard(
              context,
              'Visit Us',
              '123 Agriculture Street\nFarmland, FL 12345\nUnited States',
              Icons.location_on_outlined,
              onTap: () => _openMap('123 Agriculture Street, Farmland, FL 12345'),
            ),
            _buildContactCard(
              context,
              'Call Us',
              '+1 (555) 123-4567\nMon - Fri, 9am - 6pm EST',
              Icons.phone_outlined,
              onTap: () => _makePhoneCall('+15551234567'),
            ),
            _buildContactCard(
              context,
              'Email Us',
              'info@vagapp.com',
              Icons.email_outlined,
              onTap: () => _launchEmail('info@vagapp.com'),
            ),
            
            SizedBox(height: AppDimensions.spacingSmall),
            
            // Contact Form with enhanced design
            Container(
              padding: EdgeInsets.all(AppDimensions.spacingMedium),
              decoration: BoxDecoration(
                color: AppConstants.getSurfaceColor(context),
                borderRadius: BorderRadius.circular(
                  AppConstants.getPlatformBorderRadius(context) * 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Send us a Message',
                    style: AppTextStyles.subheading.copyWith(
                      color: AppConstants.primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: AppDimensions.spacingMedium),
                  
                  // Form Fields using PlatformTextField
                  PlatformTextField(
                    controller: _nameController,
                    placeholder: 'Your Name',
                    prefixIcon: Icons.person_outline,
                  ),
                  SizedBox(height: AppDimensions.spacingSmall),
                  
                  PlatformTextField(
                    controller: _emailController,
                    placeholder: 'Email Address',
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon: Icons.email_outlined,
                  ),
                  SizedBox(height: AppDimensions.spacingSmall),
                  
                  PlatformTextField(
                    controller: _subjectController,
                    placeholder: 'Subject',
                    prefixIcon: Icons.subject_outlined,
                  ),
                  SizedBox(height: AppDimensions.spacingSmall),
                  
                  // Message field with enhanced styling
                  SizedBox(
                    height: 100,
                    child: TextField(
                      controller: _messageController,
                      maxLines: null,
                      expands: true,
                      textAlignVertical: TextAlignVertical.top,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w400,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Your Message',
                        hintStyle: TextStyle(
                          color: Colors.grey.shade400,
                          fontSize: 17,
                          fontWeight: FontWeight.w400,
                        ),
                        prefixIcon: Padding(
                          padding: const EdgeInsets.only(top: 12, left: 12),
                          child: Icon(
                            Icons.message_outlined,
                            color: Colors.black,
                          ),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: AppConstants.primaryColor, width: 1),
                        ),
                        filled: true,
                        fillColor:AppConstants.getCardColor(context),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 16,
                        ),
                      ),
                    ),
                  ),
                  
                  SizedBox(height: AppDimensions.spacingLarge),
                  
                  // Send Button using PlatformButton for consistency
                  SizedBox(
                    width: double.infinity,
                    height: AppDimensions.buttonHeight,
                    child: PlatformButton(
                      text: 'Send Message',
                      onPressed: _sendMessage,
                      isLoading: _isLoading,
                      backgroundColor: AppConstants.primaryColor,
                      textColor: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            
            SizedBox(height: AppDimensions.spacingLarge),
            // _buildSocialLinks(context),
                       Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
 Text(
              'Follow Us @Vitrox_Agritech',
              style: AppTextStyles.bodyTextGrey.copyWith(
              ),
            )
                        ],
                        
                       ) 

           
          ],
        ),
      ),
    );
  }

  Widget _buildContactCard(
    BuildContext context,
    String title,
    String description,
    IconData icon, {
    required VoidCallback onTap,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: AppDimensions.spacingMedium),
      decoration: BoxDecoration(
        color: AppConstants.getCardColor(context),
        borderRadius: BorderRadius.circular(
          AppConstants.getPlatformBorderRadius(context) * 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(
            AppConstants.getPlatformBorderRadius(context) * 1.5,
          ),
          child: Padding(
            padding: EdgeInsets.all(AppDimensions.spacingSmall),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(AppDimensions.spacingSmall),
                  decoration: BoxDecoration(
                    color: AppConstants.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icon, 
                    color: AppConstants.primaryColor, 
                    size: 20,
                  ),
                ),
                SizedBox(width: AppDimensions.spacingSmall),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: AppTextStyles.bodyTextBold.copyWith(
                          color: AppConstants.getTextColor(context),
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: AppDimensions.spacingXSmall / 2),
                      Text(
                        description,
                        style: AppTextStyles.bodyTextGrey.copyWith(
                          color: AppConstants.getTextColor(context),
                          fontSize: 13,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: AppConstants.lightTextColor,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Widget _buildSocialLinks(BuildContext context) {
  //   return Container(
  //     padding: EdgeInsets.all(AppDimensions.spacingLarge),
  //     decoration: BoxDecoration(
  //       color: AppConstants.backgroundColor,
  //       borderRadius: BorderRadius.circular(
  //         AppConstants.getPlatformBorderRadius(context) * 1.5,
  //       ),
  //       boxShadow: [
  //         BoxShadow(
  //           color: Colors.black.withOpacity(0.08),
  //           // blurRadius: 12,
  //           // offset: const Offset(0, 4),
  //         ),
  //       ],
  //     ),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Row(
  //           children: [
  //             // Container(
  //             //   padding: EdgeInsets.all(AppDimensions.spacingXSmall),
  //             //   // decoration: BoxDecoration(
  //             //   //   color: AppConstants.primaryColor.withOpacity(0.1),
  //             //   //   borderRadius: BorderRadius.circular(12),
  //             //   // ),
  //             //   // child: Icon(
  //             //   //   Icons.share_outlined,
  //             //   //   color: AppConstants.ppleaserimaryColor,
  //             //   //   size: 20,
  //             //   // ),
  //             // ),
  //             // // SizedBox(width: 12),
  //             Text(
  //               'Follow Us',
  //               style: AppTextStyles.subheading.copyWith(
  //                 color: AppConstants.primaryColor,
  //                 fontWeight: FontWeight.w600,
  //                 fontSize: 18,
  //               ),
  //             ),
  //           ],
  //         ),
  //         // SizedBox(height: AppDimensions.spacingLarge),
  //         Row(
  //           mainAxisAlignment: MainAxisAlignment.center,
  //           children: [
  //             _buildSocialIcon(
  //               Icons.facebook, 
  //               () => _launchURL('https://facebook.com/vagapp'),
  //             ),
  //             SizedBox(width: 16),
  //             _buildSocialIcon(
  //               Icons.linked_camera, 
  //               () => _launchURL('https://linkedin.com/company/vagapp'),
  //             ),
  //           ],
  //         ),
  //       ],
  //     ),
  //   );
  // }

  // Widget _buildSocialIcon(IconData icon, VoidCallback onTap) {
  //   return Container(
  //     // decoration: BoxDecoration(
  //     //   borderRadius: BorderRadius.circular(16),
  //     //   boxShadow: [
  //     //     BoxShadow(
  //     //       color: AppConstants.primaryColor.withOpacity(0.2),
  //     //       // blurRadius: 12,
  //     //       // offset: Offset(0, 4),
  //     //     ),
  //     //   ],
  //     // ),
  //     child: Material(
  //       color: Colors.transparent,
  //       child: InkWell(
  //         onTap: onTap,
  //         borderRadius: BorderRadius.circular(16),
  //         child: Container(
  //           padding: EdgeInsets.all(AppDimensions.spacingMedium),
  //             // decoration: BoxDecoration(
  //             //   color: AppConstants.primaryColor.withOpacity(0.1),
  //             //   borderRadius: BorderRadius.circular(12),
  //             // ),
  //           child: Icon(
  //             icon,
  //             color: AppConstants.primaryColor,
  //             size: 40,
  //           ),
  //         ),
  //       ),
  //     ),
  //   );
  // }

  Future<void> _launchEmail(String email) async {
    final Uri emailLaunchUri = Uri(
      scheme: 'mailto',
      path: email,
    );
    if (await canLaunchUrl(emailLaunchUri)) {
      await launchUrl(emailLaunchUri);
    }
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    }
  }

  Future<void> _openMap(String address) async {
    final Uri googleMapsUrl = Uri.parse('https://www.google.com/maps/search/?api=1&query=$address');
    if (await canLaunchUrl(googleMapsUrl)) {
      await launchUrl(googleMapsUrl);
    }
  }

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }
}
