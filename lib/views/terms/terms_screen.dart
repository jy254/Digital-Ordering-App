import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/core/responsive_helper.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/services/navigation_service.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';


class TermsScreen extends StatefulWidget {
  final bool isAdminEditing;
  
  const TermsScreen({super.key, this.isAdminEditing = false});

  @override
  State<TermsScreen> createState() => _TermsScreenState();
}

class _TermsScreenState extends State<TermsScreen> {
  bool _isEditing = false;
  final Map<String, TextEditingController> _controllers = {};
  
  final Map<String, String> _termsContent = {
    '1. Introduction': 'Welcome to VAG App. These terms and conditions outline the rules and regulations for the use of our application. By accessing this app, we assume you accept these terms and conditions. Do not continue to use VAG App if you do not agree to take all of the terms and conditions stated on this page.',
    '2. Intellectual Property Rights': 'All content included as part of the Service, such as text, graphics, logos, images, as well as the compilation thereof, and any software used on the Service, is the property of VAG App or its suppliers and protected by copyright and other laws that protect intellectual property and proprietary rights. You agree to observe and abide by all copyright and other proprietary notices, legends or other restrictions contained in any such content and will not make any changes thereto.',
    '3. User Accounts': 'When you create an account with us, you must provide information that is accurate, complete, and current at all times. Failure to do so constitutes a breach of the Terms, which may result in immediate termination of your account on our Service. You are responsible for safeguarding the password that you use to access the Service and for all activities that occur under your account.',
    '4. Products and Services': 'We make every effort to display as accurately as possible the colors, features, specifications, and details of the products available on our Service. However, we do not guarantee that the colors, features, specifications, and details of the products will be accurate, complete, reliable, current, or free of other errors, and your electronic display may not accurately reflect the actual colors and details of the products.',
    '5. Pricing and Payment': 'All prices posted on this Service are subject to change without notice. The price charged for a product or service will be the price in effect at the time the order is placed. Price increases will only affect orders placed after such changes. Posted prices do not include taxes or charges for shipping and handling. All such taxes and charges will be added to your merchandise total.',
    '6. Order Processing and Delivery': 'We will do our best to ship orders promptly. We reserve the right to ship partial orders (at no additional cost to you), and the portion of any order that is partially shipped may be charged at the time of shipment. We also reserve the right to cancel any order at any time.',
    '7. Returns and Refunds': 'Our Return and Refund Policy forms a part of these Terms and Conditions. Please review our complete Return and Refund Policy, which also governs your use of the Service, to understand your options.',
    '8. Limitation of Liability': 'In no case shall VAG App, our directors, officers, employees, affiliates, agents, contractors, interns, suppliers, service providers or licensors be liable for any injury, loss, claim, or any direct, indirect, incidental, punitive, special, or consequential damages of any kind, including, without limitation lost profits, lost revenue, lost savings, loss of data, replacement costs, or any similar damages.',
    '9. Indemnification': 'You agree to indemnify, defend and hold harmless VAG App and our parent, subsidiaries, affiliates, partners, officers, directors, agents, contractors, licensors, service providers, subcontractors, suppliers, interns and employees, harmless from any claim or demand, including reasonable attorneys\' fees, made by any third-party due to or arising out of your breach of these Terms and Conditions.',
    '10. Termination': 'We may terminate or suspend your account immediately, without prior notice or liability, for any reason whatsoever, including without limitation if you breach the Terms. Upon termination, your right to use the Service will cease immediately.',
    '11. Changes to Terms': 'We reserve the right, at our sole discretion, to modify or replace these Terms at any time. If a revision is material, we will try to provide at least 30 days notice prior to any new terms taking effect. What constitutes a material change will be determined at our sole discretion. By continuing to access or use our Service after those revisions become effective, you agree to be bound by the revised terms.',
    '12. Contact Information': 'Questions about the Terms of Service should be sent to us at terms@vagapp.com.',
  };

  @override
  void initState() {
    super.initState();
    // Initialize controllers with current content
    _termsContent.forEach((key, value) {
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
        title: 'Terms & Conditions',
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
            ..._termsContent.keys.map((title) => _buildSection(
              context,
              title,
              _controllers[title]!,
            )).toList(),
            SizedBox(height: AppDimensions.spacingLarge),
            Text(
              'By using our app, you acknowledge that you have read and understood these Terms & Conditions and agree to be bound by them.',
              style: AppTextStyles.bodyTextGrey.copyWith(fontStyle: FontStyle.italic),
            ),
            if (widget.isAdminEditing && _isEditing)
              Padding(
                padding: const EdgeInsets.only(top: 24),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => setState(() => _isEditing = false),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey.shade300,
                          foregroundColor: Colors.black87,
                        ),
                        child: const Text('Cancel'),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _saveChanges,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppConstants.primaryColor,
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('Save Changes'),
                      ),
                    ),
                  ],
                ),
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
              decoration: InputDecoration(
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
              style: AppTextStyles.bodyTextGrey.copyWith(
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
        content: Text('Terms & Conditions updated successfully!'),
        backgroundColor: AppConstants.successColor,
      ),
    );
  }
}
