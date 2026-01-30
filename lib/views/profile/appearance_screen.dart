import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';
import 'package:vag2_app/providers/theme_provider.dart';


class AppearanceScreen extends StatefulWidget {
  const AppearanceScreen({super.key});

  @override
  State<AppearanceScreen> createState() => _AppearanceScreenState();
}

class _AppearanceScreenState extends State<AppearanceScreen> {
  final List<String> _themes = ['Light', 'Dark'];

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Scaffold(
          backgroundColor: AppConstants.getSurfaceColor(context),
          appBar: PlatformAppBar(
            title: 'Appearance',
            backgroundColor: AppConstants.getBackgroundColor(context),
          ),
          body: ListView(
            padding: EdgeInsets.all(AppDimensions.spacingMedium),
            children: [
              _buildSection(
                'Theme',
                [
                  ..._themes.map((theme) => _buildThemeTile(theme, themeProvider)),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
    return Container(
      margin: EdgeInsets.only(bottom: AppDimensions.spacingLarge),
      decoration: BoxDecoration(
        color: AppConstants.getBackgroundColor(context),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppConstants.getDividerColor(context),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(AppDimensions.spacingMedium),
            child: Text(
              title,
              style: AppTextStyles.heading3.copyWith(
                color: AppConstants.getTextColor(context),
              ),
            ),
          ),
          Container(
            height: 0.5,
            color: AppConstants.getBorderColor(context),
            margin: const EdgeInsets.symmetric(horizontal: 20),
          ),
          ...children,
        ],
      ),
    );
  }

  Widget _buildThemeTile(String theme, ThemeProvider themeProvider) {
    final isSelected = (theme == 'Light' && !themeProvider.isDarkMode) ||
                     (theme == 'Dark' && themeProvider.isDarkMode);
    IconData icon;
    
    switch (theme) {
      case 'Light':
        icon = Icons.light_mode;
        break;
      case 'Dark':
        icon = Icons.dark_mode;
        break;
      default:
        icon = Icons.auto_mode;
    }

    return ListTile(
      contentPadding: EdgeInsets.symmetric(
        horizontal: AppDimensions.spacingMedium,
        vertical: AppDimensions.spacingXSmall,
      ),
      leading: Icon(
        icon,
        color: isSelected ? AppConstants.primaryColor : AppConstants.getSecondaryTextColor(context),
      ),
      title: Text(
        theme,
        style: AppTextStyles.labelText.copyWith(
          fontWeight: FontWeight.w600,
          color: isSelected ? AppConstants.primaryColor : AppConstants.getTextColor(context),
        ),
      ),
      trailing: isSelected
          ? Icon(
              Icons.check_circle,
              color: AppConstants.primaryColor,
            )
          : null,
      onTap: () async {
        final newThemeMode = theme == 'Dark' ? ThemeMode.dark : ThemeMode.light;
        await themeProvider.setThemeMode(newThemeMode);
        
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Theme changed to $theme'),
              backgroundColor: AppConstants.primaryColor,
            ),
          );
        }
      },
    );
  }
}
