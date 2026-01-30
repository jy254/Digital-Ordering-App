import 'package:flutter/material.dart';
import '../../../core/constants.dart';
import '../../../core/dimensions.dart';
import '../../../core/text_styles.dart';

class AdminPeriodSelector extends StatelessWidget {
  final String selectedPeriod;
  final List<String> periods;
  final Function(String) onPeriodChanged;

  const AdminPeriodSelector({
    Key? key,
    required this.selectedPeriod,
    required this.periods,
    required this.onPeriodChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(AppDimensions.spacingMedium), // Standardized spacing
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: periods.map((period) {
            final isSelected = period == selectedPeriod;
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: FilterChip(
                label: Text(period),
                selected: isSelected,
                onSelected: (selected) => onPeriodChanged(period),
                backgroundColor: Colors.grey[100],
                selectedColor: AppConstants.primaryColor.withOpacity(0.2),
                labelStyle: AppTextStyles.bodyText.copyWith(
                  color: isSelected ? AppConstants.primaryColor : Colors.grey[700],
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: BorderSide(
                    color: isSelected ? AppConstants.primaryColor : Colors.transparent,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}