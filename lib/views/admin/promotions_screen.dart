import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart'; // <-- NEW: Import the package
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';

// Main screen widget
class PromotionsScreen extends StatefulWidget {
  const PromotionsScreen({Key? key}) : super(key: key);

  @override
  State<PromotionsScreen> createState() => _PromotionsScreenState();
}

class _PromotionsScreenState extends State<PromotionsScreen> with TickerProviderStateMixin {
  late TabController _tabController;
  late List<Map<String, dynamic>> _allPromotions;
  late List<Map<String, dynamic>> _activePromotions;
  late List<Map<String, dynamic>> _scheduledPromotions;
  late List<Map<String, dynamic>> _expiredPromotions;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      if (mounted) {
        setState(() {});
      }
    });

    _allPromotions = [
      ..._getMockActivePromotions(),
      ..._getMockScheduledPromotions(),
      ..._getMockExpiredPromotions(),
    ];

    _filterPromotions();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _filterPromotions() {
    setState(() {
      _activePromotions = _allPromotions.where((p) => p['status'] == 'active').toList();
      _scheduledPromotions = _allPromotions.where((p) => p['status'] == 'scheduled').toList();
      _expiredPromotions = _allPromotions.where((p) => p['status'] == 'expired').toList();
    });
  }

  String _getPromotionStatus(DateTime startDate, DateTime endDate) {
    final now = DateTime.now();
    final endOfDay = DateTime(endDate.year, endDate.month, endDate.day, 23, 59, 59);

    if (now.isBefore(startDate)) {
      return 'scheduled';
    } else if (now.isAfter(endOfDay)) {
      return 'expired';
    } else {
      return 'active';
    }
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'active': return Colors.green;
      case 'scheduled': return Colors.orange;
      case 'expired': return Colors.red;
      default: return Colors.grey;
    }
  }

  IconData _getPromotionIcon(String type) {
    switch (type.toLowerCase()) {
      case 'percentage': return Icons.percent;
      case 'fixed': return Icons.attach_money;
      case 'free_delivery': return Icons.local_shipping;
      default: return Icons.local_offer;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.surfaceColor,
      appBar: PlatformAppBar(
        title: 'Promotions',
        backgroundColor: Colors.white,
        foregroundColor: AppConstants.textColor,
        actions: [
          Container(
            margin: const EdgeInsets.only(
              right: AppDimensions.spacingSmall,
              top: AppDimensions.spacingXSmall,
              bottom: AppDimensions.spacingXSmall
            ),
            child: ElevatedButton(
              onPressed: _addPromotion,
              child: const Text('New'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppConstants.primaryColor,
                foregroundColor: Colors.white,
                elevation: 0,
                minimumSize: Size.zero,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 6),
          _buildSegmentedControl(),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildPromotionsList(_activePromotions),
                _buildPromotionsList(_scheduledPromotions),
                _buildPromotionsList(_expiredPromotions),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSegmentedControl() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color.fromARGB(148, 230, 229, 229),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          _buildTabItem(index: 0, text: 'Active'),
          _buildTabItem(index: 1, text: 'Scheduled'),
          _buildTabItem(index: 2, text: 'Expired'),
        ],
      ),
    );
  }

  Widget _buildTabItem({required int index, required String text}) {
    final isSelected = _tabController.index == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => _tabController.animateTo(index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            boxShadow: isSelected ? [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 4,
                offset: const Offset(0, 2),
              )
            ] : null,
          ),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyText.copyWith(
              fontWeight: FontWeight.w600,
              color: isSelected ? AppConstants.primaryColor : Colors.grey[600],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPromotionsList(List<Map<String, dynamic>> promotions) {
    if (promotions.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.local_offer_outlined, size: 64, color: Colors.grey[400]),
            const SizedBox(height: AppDimensions.spacingMedium),
            Text('No promotions found', style: AppTextStyles.bodyText.copyWith(color: Colors.grey[600])),
          ],
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.spacingSmall),
      itemCount: promotions.length,
      itemBuilder: (context, index) {
        final promotion = promotions[index];
        return Padding(
          padding: const EdgeInsets.only(top: 6, bottom: 6),
          child: _buildPromotionCard(promotion),
        );
      },
    );
  }

  Widget _buildPromotionCard(Map<String, dynamic> promotion) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            spreadRadius: 0,
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: _getStatusColor(promotion['status']).withOpacity(0.1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: _getStatusColor(promotion['status']).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    _getPromotionIcon(promotion['type']),
                    color: _getStatusColor(promotion['status']),
                    size: 22,
                  ),
                ),
                const SizedBox(width: AppDimensions.spacingSmall),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(promotion['title'], style: AppTextStyles.heading2.copyWith(fontSize: 18, fontWeight: FontWeight.w600, color: AppConstants.textColor)),
                      const SizedBox(height: 2),
                      Text('Code: ${promotion['code']}', style: AppTextStyles.bodyText.copyWith(color: AppConstants.lightTextColor, fontSize: 13)),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: _getStatusColor(promotion['status']),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(promotion['status'], style: AppTextStyles.bodyText.copyWith(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(promotion['description'], style: AppTextStyles.bodyText.copyWith(fontSize: 13)),
                const SizedBox(height: AppDimensions.spacingSmall),
                Wrap(
                  spacing: AppDimensions.spacingXSmall,
                  runSpacing: AppDimensions.spacingSmall,
                  children: [
                    _buildInfoChip('Discount', '${promotion['discount']}${promotion['type'] == 'percentage' ? '%' : '\$'}'),
                    _buildInfoChip('Used', '${promotion['usageCount']}/${promotion['usageLimit']}'),
                    _buildInfoChip('Valid Until', promotion['endDate']),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => _editPromotion(promotion),
                        child: const Text('Edit'),
                        style: OutlinedButton.styleFrom(
                          backgroundColor: AppConstants.primaryColor,
                          foregroundColor: AppConstants.backgroundColor,
                          side: BorderSide(color: AppConstants.primaryColor),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                    const SizedBox(width: AppDimensions.spacingSmall),
                    Container(
                      height: 42,
                      width: 50,
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: IconButton(
                        onPressed: () => _deletePromotion(promotion),
                        icon: const Icon(Icons.remove_circle_outline),
                        color: Colors.red,
                        iconSize: 22,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoChip(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.spacingSmall, vertical: 4),
      decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(8)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppTextStyles.bodyText.copyWith(color: Colors.grey[600], fontSize: 10)),
          const SizedBox(height: 1),
          Text(value, style: AppTextStyles.bodyText.copyWith(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  void _addPromotion() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return _PromotionFormDialog(
          onSave: (newPromotionData) {
            setState(() {
              newPromotionData['id'] = DateTime.now().millisecondsSinceEpoch.toString();
              newPromotionData['usageCount'] = 0;
              final startDate = DateTime.parse(newPromotionData['startDate']);
              final endDate = DateTime.parse(newPromotionData['endDate']);
              newPromotionData['status'] = _getPromotionStatus(startDate, endDate);
              _allPromotions.add(newPromotionData);
              _filterPromotions();
            });
            Navigator.of(context).pop();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Promotion created successfully!')),
            );
          },
        );
      },
    );
  }

  void _editPromotion(Map<String, dynamic> promotion) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return _PromotionFormDialog(
          promotion: promotion,
          onSave: (updatedPromotionData) {
            setState(() {
              final index = _allPromotions.indexWhere((p) => p['id'] == promotion['id']);
              if (index != -1) {
                final startDate = DateTime.parse(updatedPromotionData['startDate']);
                final endDate = DateTime.parse(updatedPromotionData['endDate']);
                updatedPromotionData['status'] = _getPromotionStatus(startDate, endDate);
                updatedPromotionData['id'] = promotion['id'];
                updatedPromotionData['usageCount'] = promotion['usageCount'];
                _allPromotions[index] = updatedPromotionData;
                _filterPromotions();
              }
            });
            Navigator.of(context).pop();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('"${promotion['title']}" updated successfully!')),
            );
          },
        );
      },
    );
  }
  
  void _deletePromotion(Map<String, dynamic> promotion) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Remove Promotion'),
        content: Text('Are you sure you want to remove "${promotion['title']}"? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: AppConstants.textColor)),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _allPromotions.removeWhere((p) => p['id'] == promotion['id']);
                _filterPromotions();
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('"${promotion['title']}" removed!')),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
  }
}

// --- Mock Data ---
List<Map<String, dynamic>> _getMockActivePromotions() {
  return [
    {'id': '1', 'title': 'Summer Sale', 'code': 'SUMMER2024', 'description': 'Get 20% off on all fresh fruits and vegetables.', 'type': 'percentage', 'discount': 20, 'status': 'active', 'startDate': '2024-06-01', 'endDate': '2025-08-31', 'usageCount': 45, 'usageLimit': 100},
    {'id': '2', 'title': 'Free Delivery', 'code': 'FREEDEL', 'description': 'Free delivery on orders above \$50.', 'type': 'free_delivery', 'discount': 5, 'status': 'active', 'startDate': '2024-07-01', 'endDate': '2025-12-31', 'usageCount': 123, 'usageLimit': 500},
  ];
}
List<Map<String, dynamic>> _getMockScheduledPromotions() {
  return [
    {'id': '3', 'title': 'Back to School', 'code': 'SCHOOL2025', 'description': '15% off on lunch boxes and healthy snacks.', 'type': 'percentage', 'discount': 15, 'status': 'scheduled', 'startDate': '2025-09-01', 'endDate': '2025-09-30', 'usageCount': 0, 'usageLimit': 200},
  ];
}
List<Map<String, dynamic>> _getMockExpiredPromotions() {
  return [
    {'id': '4', 'title': 'Spring Fresh', 'code': 'SPRING2024', 'description': '25% off on seasonal vegetables.', 'type': 'percentage', 'discount': 25, 'status': 'expired', 'startDate': '2024-03-01', 'endDate': '2024-05-31', 'usageCount': 87, 'usageLimit': 150},
  ];
}

// =========================================================================
// ==                           PROMOTION FORM DIALOG                       ==
// =========================================================================

/// NEW: A simple data model for the promotion types for type safety.
class PromotionType {
  final String value;
  final String label;
  final IconData icon;

  const PromotionType({
    required this.value,
    required this.label,
    required this.icon,
  });
}

class _PromotionFormDialog extends StatefulWidget {
  final Map<String, dynamic>? promotion;
  final Function(Map<String, dynamic> data) onSave;

  const _PromotionFormDialog({
    Key? key,
    this.promotion,
    required this.onSave,
  }) : super(key: key);

  @override
  _PromotionFormDialogState createState() => _PromotionFormDialogState();
}

class _PromotionFormDialogState extends State<_PromotionFormDialog> {
  final _formKey = GlobalKey<FormState>();
  bool get _isEditing => widget.promotion != null;

  late TextEditingController _titleController;
  late TextEditingController _codeController;
  late TextEditingController _descriptionController;
  late TextEditingController _discountController;
  late TextEditingController _usageLimitController;
  String? _selectedType;
  DateTime? _startDate;
  DateTime? _endDate;

  // NEW: A type-safe list of promotion type options.
  final List<PromotionType> _promotionTypes = [
    const PromotionType(value: 'percentage', label: 'Percentage', icon: Icons.percent_rounded),
    const PromotionType(value: 'fixed', label: 'Fixed Amount', icon: Icons.attach_money_rounded),
    const PromotionType(value: 'free_delivery', label: 'Free Delivery', icon: Icons.local_shipping_rounded),
  ];

  @override
  void initState() {
    super.initState();
    final p = widget.promotion;

    _titleController = TextEditingController(text: p?['title'] ?? '');
    _codeController = TextEditingController(text: p?['code'] ?? '');
    _descriptionController = TextEditingController(text: p?['description'] ?? '');
    _discountController = TextEditingController(text: p?['discount']?.toString() ?? '');
    _usageLimitController = TextEditingController(text: p?['usageLimit']?.toString() ?? '');
    _selectedType = p?['type'] ?? 'percentage';
    _startDate = p?['startDate'] != null ? DateTime.parse(p!['startDate']) : null;
    _endDate = p?['endDate'] != null ? DateTime.parse(p!['endDate']) : null;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _codeController.dispose();
    _descriptionController.dispose();
    _discountController.dispose();
    _usageLimitController.dispose();
    super.dispose();
  }

  /// REFACTORED: This method now uses the new custom date picker dialog.
  Future<void> _pickDate(bool isStartDate) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    
    DateTime firstDate;
    DateTime lastDate = now.add(const Duration(days: 365 * 2));
    
    if (isStartDate) {
      firstDate = today;
    } else {
      firstDate = _startDate ?? today;
    }
    
    DateTime initialDate;
    if (isStartDate) {
      initialDate = _startDate ?? today;
    } else {
      final baseDate = _startDate ?? today;
      initialDate = _endDate ?? baseDate.add(const Duration(days: 30));
    }
    
    if (initialDate.isBefore(firstDate)) initialDate = firstDate;
    if (initialDate.isAfter(lastDate)) initialDate = lastDate;

    final pickedDate = await showDialog<DateTime>(
      context: context,
      builder: (context) => _CustomDatePickerDialog(
        initialDate: initialDate,
        firstDate: firstDate,
        lastDate: lastDate,
      ),
    );

    if (pickedDate != null) {
      setState(() {
        if (isStartDate) {
          _startDate = pickedDate;
          if (_endDate != null && _endDate!.isBefore(_startDate!)) {
            _endDate = _startDate!.add(const Duration(days: 30));
            _showDateAdjustmentSnackBar('End date adjusted to maintain valid range');
          }
        } else {
          if (_startDate != null && pickedDate.isBefore(_startDate!)) {
            _showErrorSnackBar('End date cannot be before start date');
            return;
          }
          _endDate = pickedDate;
        }
      });
    }
  }

  void _showDateAdjustmentSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.info_outline, color: Colors.white, size: 20),
            const SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: AppConstants.primaryColor,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error_outline, color: Colors.white, size: 20),
            const SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: AppConstants.errorColor,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      if (_startDate == null || _endDate == null) {
        _showErrorSnackBar('Please select a start and end date.');
        return;
      }

      final data = {
        'title': _titleController.text,
        'code': _codeController.text,
        'description': _descriptionController.text,
        'type': _selectedType,
        'discount': num.parse(_discountController.text),
        'usageLimit': int.parse(_usageLimitController.text),
        'startDate': DateFormat('yyyy-MM-dd').format(_startDate!),
        'endDate': DateFormat('yyyy-MM-dd').format(_endDate!),
      };
      widget.onSave(data);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 22, vertical: 100),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 400),
        decoration: BoxDecoration(
          color: AppConstants.backgroundColor,
          borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context) * 2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 20,
              offset: const Offset(0, 10),
              spreadRadius: 0,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppConstants.backgroundColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(AppConstants.getPlatformBorderRadius(context) * 2),
                  topRight: Radius.circular(AppConstants.getPlatformBorderRadius(context) * 2),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppConstants.primaryColor,
                      borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
                    ),
                    child: Icon(
                      _isEditing ? Icons.edit : Icons.add,
                      color: AppConstants.backgroundColor,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      _isEditing ? 'Edit Promotion' : 'Add New Promotion',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: AppConstants.textColor),
                    ),
                  ),
                ],
              ),
            ),
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(18),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      _buildStyledTextField(controller: _titleController, label: 'Title', hint: 'e.g., Summer Sale', icon: Icons.title, validator: (value) => value!.isEmpty ? 'Please enter a title' : null),
                      const SizedBox(height: 16),
                      _buildStyledTextField(controller: _codeController, label: 'Promotion Code', hint: 'e.g., SUMMER2025', icon: Icons.qr_code, validator: (value) => value!.isEmpty ? 'Please enter a code' : null),
                      const SizedBox(height: 16),
                      _buildStyledTextField(controller: _descriptionController, label: 'Description', hint: 'Promotion description', icon: Icons.description, maxLines: 3, validator: (value) => value!.isEmpty ? 'Please enter a description' : null),
                      const SizedBox(height: 16),
                      _buildStyledDropdown(),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(child: _buildStyledTextField(controller: _discountController, label: 'Discount Value', hint: 'e.g., 20 or 5', icon: Icons.percent, keyboardType: TextInputType.number, validator: (value) => value!.isEmpty ? 'Please enter a value' : null)),
                          const SizedBox(width: 12),
                          Expanded(child: _buildStyledTextField(controller: _usageLimitController, label: 'Usage Limit', hint: 'e.g., 100', icon: Icons.people, keyboardType: TextInputType.number, validator: (value) => value!.isEmpty ? 'Please enter a limit' : null)),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(child: _buildStyledDatePicker(label: 'Start Date', date: _startDate, onTap: () => _pickDate(true))),
                          const SizedBox(width: 12),
                          Expanded(child: _buildStyledDatePicker(label: 'End Date', date: _endDate, onTap: () => _pickDate(false))),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppConstants.backgroundColor,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(AppConstants.getPlatformBorderRadius(context) * 2),
                  bottomRight: Radius.circular(AppConstants.getPlatformBorderRadius(context) * 2),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: TextButton.styleFrom(
                        backgroundColor: AppConstants.backgroundColor,
                        foregroundColor: AppConstants.lightTextColor,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)), side: BorderSide(color: AppConstants.lightTextColor.withOpacity(0.3))),
                      ),
                      child: const Text('Cancel', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _submitForm,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppConstants.primaryColor,
                        foregroundColor: AppConstants.backgroundColor,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context))),
                      ),
                      child: Text(_isEditing ? 'Save Changes' : 'Create', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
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

  Widget _buildStyledTextField({required TextEditingController controller, required String label, required String hint, required IconData icon, int maxLines = 1, TextInputType? keyboardType, String? Function(String?)? validator}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppConstants.textColor)),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          validator: validator,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: AppConstants.lightTextColor, fontSize: 16),
            filled: true,
            fillColor: const Color.fromARGB(148, 230, 229, 229),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)), borderSide: BorderSide.none),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)), borderSide: BorderSide(color: AppConstants.primaryColor, width: 2)),
            errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)), borderSide: BorderSide(color: AppConstants.errorColor, width: 1)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          ),
        ),
      ],
    );
  }

  /// REFACTORED: This method now uses the modern, type-safe DropdownMenu.
  Widget _buildStyledDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Type', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppConstants.textColor)),
        const SizedBox(height: 8),
        DropdownMenu<PromotionType>(
          expandedInsets: EdgeInsets.zero,
          initialSelection: _promotionTypes.firstWhere(
            (type) => type.value == _selectedType,
            orElse: () => _promotionTypes.first,
          ),
          onSelected: (PromotionType? type) {
            if (type != null) {
              setState(() {
                _selectedType = type.value;
              });
            }
          },
          dropdownMenuEntries: _promotionTypes.map((PromotionType type) {
            return DropdownMenuEntry<PromotionType>(
              value: type,
              label: type.label,
              leadingIcon: Icon(
                type.icon,
                size: 18,
                color: AppConstants.textColor.withOpacity(0.7),
              ),
              style: MenuItemButton.styleFrom(
                textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
              ),
            );
          }).toList(),
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: const Color.fromARGB(148, 230, 229, 229),
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStyledDatePicker({required String label, required DateTime? date, required VoidCallback onTap}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppConstants.textColor)),
        const SizedBox(height: 8),
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
            decoration: BoxDecoration(
              color: const Color.fromARGB(148, 230, 229, 229),
              borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  date != null ? DateFormat.yMMMd().format(date) : 'Select Date',
                  style: TextStyle(
                    color: date != null ? AppConstants.textColor : AppConstants.lightTextColor,
                    fontSize: 16,
                  ),
                ),
                Icon(Icons.arrow_drop_down, color: AppConstants.lightTextColor, size: 22),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// =========================================================================
// ==                      NEW: CUSTOM DATE PICKER DIALOG                   ==
// =========================================================================

class _CustomDatePickerDialog extends StatefulWidget {
  final DateTime initialDate;
  final DateTime firstDate;
  final DateTime lastDate;

  const _CustomDatePickerDialog({
    required this.initialDate,
    required this.firstDate,
    required this.lastDate,
  });

  @override
  State<_CustomDatePickerDialog> createState() => _CustomDatePickerDialogState();
}

class _CustomDatePickerDialogState extends State<_CustomDatePickerDialog> {
  late DateTime _focusedDay;
  DateTime? _selectedDay;

  @override
  void initState() {
    super.initState();
    _focusedDay = widget.initialDate;
    _selectedDay = widget.initialDate;
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppConstants.backgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context) * 2),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top :5,left: 16, right: 16,bottom: 12),

        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TableCalendar(
              firstDay: widget.firstDate,
              lastDay: widget.lastDate,
              focusedDay: _focusedDay,
              selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
              onDaySelected: (selectedDay, focusedDay) {
                setState(() {
                  _selectedDay = selectedDay;
                  _focusedDay = focusedDay;
                });
              },
              onPageChanged: (focusedDay) {
                _focusedDay = focusedDay;
              },
              headerStyle: HeaderStyle(
                formatButtonVisible: false,
                titleCentered: true,
                titleTextStyle: TextStyle(
                  color: AppConstants.textColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              calendarStyle: CalendarStyle(
                selectedDecoration: BoxDecoration(
                  color: AppConstants.primaryColor,
                  shape: BoxShape.circle,
                ),
                todayDecoration: BoxDecoration(
                  color: AppConstants.primaryColor.withOpacity(0.3),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Cancel'),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: () {
                    Navigator.of(context).pop(_selectedDay);
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: AppConstants.primaryColor,
                  ),
                  child: const Text('Select'),
                ),
                
              ],
            ),
          ],
        ),
      ),
    );
  }
}