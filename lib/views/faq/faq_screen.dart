import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/core/responsive_helper.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/services/navigation_service.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';

class FAQScreen extends StatefulWidget {
  final bool isAdminEditing;
  
  const FAQScreen({super.key, this.isAdminEditing = false});

  @override
  State<FAQScreen> createState() => _FAQScreenState();
}

class _FAQScreenState extends State<FAQScreen> {
  bool _isEditing = false;
  final Map<String, Map<String, TextEditingController>> _controllers = {};
  
  final Map<String, Map<String, String>> _faqContent = {
    'faq1': {
      'question': 'How do I place an order?',
      'answer': 'You can place an order by browsing our products, adding them to your cart, and proceeding to checkout.',
    },
    'faq2': {
      'question': 'What payment methods do you accept?',
      'answer': 'We accept various payment methods including credit/debit cards, mobile payments, and cash on delivery.',
    },
    'faq3': {
      'question': 'How can I track my order?',
      'answer': 'Once your order is shipped, you will receive a tracking number via email or SMS to track your order status.',
    },
    'faq4': {
      'question': 'What is your return policy?',
      'answer': 'We accept returns within 14 days of delivery. Items must be in original condition with all tags attached.',
    },
    'faq5': {
      'question': 'Do you offer international shipping?',
      'answer': 'Currently, we only ship within the country. We plan to expand our shipping options in the future.',
    },
  };

  @override
  void initState() {
    super.initState();
    // Initialize controllers with current content
    _faqContent.forEach((key, faq) {
      _controllers[key] = {
        'question': TextEditingController(text: faq['question']!),
        'answer': TextEditingController(text: faq['answer']!),
      };
    });
  }

  @override
  void dispose() {
    _controllers.values.forEach((controllerMap) {
      controllerMap.values.forEach((controller) => controller.dispose());
    });
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PlatformAppBar(
        title: 'FAQs',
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
        // Show edit/save actions only for admin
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
            : null,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
            ..._faqContent.keys.map((key) => _buildFAQItem(
              key,
              _controllers[key]!['question']!,
              _controllers[key]!['answer']!,
            )).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildFAQItem(String key, TextEditingController questionController, TextEditingController answerController) {
    return Card(
      margin: EdgeInsets.only(bottom: AppDimensions.spacingMedium),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          title: _isEditing && widget.isAdminEditing
              ? TextFormField(
                  controller: questionController,
                  style: AppTextStyles.bodyTextBold.copyWith(
                    color: AppConstants.getTextColor(context),
                  ),
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: AppConstants.primaryColor),
                    ),
                    labelText: 'Question',
                  ),
                )
              : Text(
                  questionController.text,
                  style: AppTextStyles.bodyTextBold.copyWith(
                    color: AppConstants.getTextColor(context),
                  ),
                ),
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                AppDimensions.spacingSmall,
                AppDimensions.spacingSmall,
                AppDimensions.spacingSmall,
                AppDimensions.spacingSmall,
              ),
              child: _isEditing && widget.isAdminEditing
                  ? TextFormField(
                      controller: answerController,
                      maxLines: null,
                      style: AppTextStyles.bodyTextGrey,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: AppConstants.primaryColor),
                        ),
                        labelText: 'Answer',
                      ),
                    )
                  : Text(
                      answerController.text,
                      style: AppTextStyles.bodyTextGrey,
                    ),
            ),
          ],
        ),
      ),
    );
  }

  void _saveChanges() {
    setState(() => _isEditing = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('FAQs updated successfully!'),
        backgroundColor: AppConstants.primaryColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}
