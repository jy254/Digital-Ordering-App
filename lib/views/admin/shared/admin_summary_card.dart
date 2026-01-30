import 'package:flutter/material.dart';
import '../../../core/constants.dart';
import '../../../core/dimensions.dart';
import '../../../core/text_styles.dart';

class AdminSummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final String? subtitle;
  final String? changePercentage;
  final bool showTrending;

  const AdminSummaryCard({
    Key? key,
    required this.title,
    required this.value,
    this.subtitle,
    this.changePercentage,
    this.showTrending = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.spacingLarge), // Standardized padding
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppConstants.primaryColor,
            AppConstants.primaryColor.withOpacity(0.8),
          ],
        ),
        borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context) + 4),
        boxShadow: [
          BoxShadow(
            color: AppConstants.primaryColor.withOpacity(0.3),
            spreadRadius: 0,
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: AppTextStyles.bodyText.copyWith(
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
              ),
              if (showTrending && changePercentage != null)
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppDimensions.spacingSmall,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        changePercentage!.startsWith('+') ? Icons.trending_up : Icons.trending_down,
                        color: Colors.white,
                        size: 16,
                      ),
                      SizedBox(width: 4),
                      Text(
                        changePercentage!,
                        style: AppTextStyles.labelText.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          SizedBox(height: AppDimensions.spacingMedium),
          Text(
            value,
            style: AppTextStyles.heading1.copyWith(
              fontSize: 36,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          if (subtitle != null) ...[
            SizedBox(height: AppDimensions.spacingXSmall),
            Text(
              subtitle!,
              style: AppTextStyles.bodyText.copyWith(
                color: Colors.white.withOpacity(0.8),
                fontSize: 14,
              ),
            ),
          ],
        ],
      ),
    );
  }
}