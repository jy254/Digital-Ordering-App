import 'package:flutter/material.dart';
import '../../../core/constants.dart';
import '../../../core/text_styles.dart';

class AdminDetailTabs extends StatelessWidget {
  final TabController tabController;
  final List<String> tabLabels;
  final List<Widget> tabViews;

  const AdminDetailTabs({
    Key? key,
    required this.tabController,
    required this.tabLabels,
    required this.tabViews,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: TabBar(
            controller: tabController,
            indicatorColor: AppConstants.primaryColor,
            labelColor: AppConstants.primaryColor,
            unselectedLabelColor: Colors.grey[600],
            labelStyle: AppTextStyles.labelText.copyWith(
              fontWeight: FontWeight.w600,
            ),
            unselectedLabelStyle: AppTextStyles.labelText,
            tabs: tabLabels.map((label) => Tab(text: label)).toList(),
          ),
        ),
        SizedBox(
          height: 500,
          child: TabBarView(
            controller: tabController,
            children: tabViews,
          ),
        ),
      ],
    );
  }
}