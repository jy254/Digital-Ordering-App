import 'package:flutter/material.dart';
// import 'package.flutter/widgets.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/core/responsive_helper.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/services/navigation_service.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';


class PrivacyScreen extends StatefulWidget {
  final bool isAdminEditing;
  
  const PrivacyScreen({super.key, this.isAdminEditing = false});

  @override
  State<PrivacyScreen> createState() => _PrivacyScreenState();
}

class _PrivacyScreenState extends State<PrivacyScreen> {
  bool _isEditing = false;
  final Map<String, TextEditingController> _controllers = {};
  
  final Map<String, String> _privacyContent = {
    '1. Introduction': 'At VAG App, we respect your privacy and are committed to protecting your personal data. This privacy policy will inform you about how we look after your personal data when you visit our app and tell you about your privacy rights and how the law protects you.',
    '2. Information We Collect': 'We may collect, use, store and transfer different kinds of personal data about you which we have grouped together as follows:\n\n• Identity Data: Includes first name, last name, username or similar identifier.\n• Contact Data: Includes billing address, delivery address, email address and telephone numbers.',
    '3. How We Use Your Data': 'We will only use your personal data when the law allows us to. Most commonly, we will use your personal data in the following circumstances:\n\n• To register you as a new customer\n• To process and deliver your orders\n• To manage our relationship with you\n• To enable you to partake in a prize draw, competition or complete a survey',
    '4. Data Security': 'We have put in place appropriate security measures to prevent your personal data from being accidentally lost, used or accessed in an unauthorized way, altered or disclosed. In addition, we limit access to your personal data to those employees, agents, contractors and other third parties who have a business need to know.',
    '5. Data Retention': 'We will only retain your personal data for as long as necessary to fulfill the purposes we collected it for, including for the purposes of satisfying any legal, accounting, or reporting requirements.',
    '6. Your Legal Rights': 'Under certain circumstances, you have rights under data protection laws in relation to your personal data, including the right to request access, correction, erasure, restriction, transfer, to object to processing, to portability of data and (where the lawful ground of processing is consent) to withdraw consent.',
    '7. Contact Us': 'If you have any questions about this privacy policy or our privacy practices, please contact us at privacy@vagapp.com.',
  };

  @override
  void initState() {
    super.initState();
    // Initialize controllers with current content
    _privacyContent.forEach((key, value) {
      _controllers[key] = TextEditingController(text: value);
    });
  }

  @override
  void dispose() {
    _controllers.values.forEach((controller) => controller.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PlatformAppBar(
        title: 'Privacy Policy',
        backgroundColor: AppConstants.getBackgroundColor(context),
        foregroundColor: AppConstants.getTextColor(context),
        leading: !widget.isAdminEditing
            ? IconButton(
                icon: Icon(
                  Icons.arrow_back,
                  color: AppConstants.getTextColor(context),
                ),
                // onPressed: () => Navigator.pop(context),
                onPressed: () => NavigationService().navigateToHome(),
              )
            : null, 
        // --- FIX: Only show actions if isAdminEditing is true ---
        actions: widget.isAdminEditing
            ? [
                IconButton(
                  icon: Icon(_isEditing ? Icons.save : Icons.edit),
                  onPressed: () {
                    if (_isEditing) {
                      _saveChanges();
                    } else {
                      setState(() => _isEditing = true);
                    }
                  },
                ),
                if (_isEditing)
                  IconButton(
                    icon: const Icon(Icons.cancel),
                    onPressed: () => setState(() => _isEditing = false),
                  ),
              ] 
            : null, // No actions for regular users
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Last Updated: June 27, 2025',
              style: AppTextStyles.bodyTextGrey.copyWith(
                fontStyle: FontStyle.italic,
              ),
            ),
            SizedBox(height: AppDimensions.spacingLarge),
            if (widget.isAdminEditing && _isEditing)
              Container(
                padding: const EdgeInsets.all(12),
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: AppConstants.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(Icons.edit, color: AppConstants.primaryColor),
                    const SizedBox(width: 8),
                    Text(
                      'Editing Mode',
                      style: AppTextStyles.labelText.copyWith(
                        color: AppConstants.primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
            ..._privacyContent.keys.map((title) => _buildSection(
                  context,
                  title,
                  _controllers[title]!,
                )).toList(),
            SizedBox(height: AppDimensions.spacingLarge),
            Text(
              'By using our app, you acknowledge that you have read and understood this Privacy Policy.',
              style: AppTextStyles.bodyTextGrey.copyWith(fontStyle: FontStyle.italic),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, TextEditingController controller) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppDimensions.spacingLarge),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTextStyles.subheading.copyWith(
              color: AppConstants.primaryColor,
            ),
          ),
          SizedBox(height: AppDimensions.spacingXSmall),
          if (_isEditing && widget.isAdminEditing)
            TextFormField(
              controller: controller,
              maxLines: null,
              style: AppTextStyles.bodyText,
              decoration: InputDecoration(
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: AppConstants.primaryColor),
                ),
              ),
            )
          else
            Text(
              controller.text,
              style: AppTextStyles.bodyText.copyWith(
                color: AppConstants.getTextColor(context),
              ),
            ),
        ],
      ),
    );
  }

  void _saveChanges() {
    setState(() => _isEditing = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Privacy Policy updated successfully!'),
        backgroundColor: AppConstants.successColor,
      ),
    );
  }
}