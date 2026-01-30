import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:vag2_app/core/constants.dart';

/// A widget that renders differently based on the platform
class PlatformAwareWidget extends StatelessWidget {
  final Widget Function(BuildContext) materialBuilder;
  final Widget Function(BuildContext) cupertinoBuilder;

  const PlatformAwareWidget({
    super.key,
    required this.materialBuilder,
    required this.cupertinoBuilder,
  });

  @override
  Widget build(BuildContext context) {
    return AppConstants.isIOS(context)
        ? cupertinoBuilder(context)
        : materialBuilder(context);
  }
}

/// A platform-aware button that uses ElevatedButton on Android and CupertinoButton on iOS
class PlatformButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color? textColor;
  final bool isLoading;

  const PlatformButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor,
    this.textColor,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return PlatformAwareWidget(
      materialBuilder: (context) => ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? const Color(0xFF4A5B4B), // Dark green/grey color
          foregroundColor: textColor ?? Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25.0), // More rounded corners
          ),
          padding: const EdgeInsets.symmetric(vertical: 12), // Taller button
          elevation: 0, // No shadow
        ),
        child: isLoading
            ?  SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  color: AppConstants.getCardColor(context),
                  strokeWidth: 2,
                ),
              )
            : Text(
                text,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w500, letterSpacing: -0.41, // Adjusted letter spac
                ),
              ),
      ),
      cupertinoBuilder: (context) => CupertinoButton(
        onPressed: isLoading ? null : onPressed,
        color: backgroundColor ?? const Color(0xFF4A5B4B), // Dark green/grey color
        borderRadius: BorderRadius.circular(25.0), // More rounded corners
        padding: const EdgeInsets.symmetric(vertical: 12), // Taller button
        child: isLoading
            ? const CupertinoActivityIndicator()
            : Text(
                text,
                style: TextStyle(
                  color: textColor ?? Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.41,
                ),
              ),
      ),
    );
  }
}

/// A platform-aware text field
class PlatformTextField extends StatelessWidget {
  final TextEditingController controller;
  final String placeholder;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final VoidCallback? onSuffixIconPressed;
  final bool obscureText;
  final TextInputType keyboardType;
  final String? errorText;
  final Function(String)? onChanged;
  final Function(String)? onSubmitted;

  const PlatformTextField({
    super.key,
    required this.controller,
    required this.placeholder,
    this.prefixIcon,
    this.suffixIcon,
    this.onSuffixIconPressed,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.errorText,
    this.onChanged,
    this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 65,
      child: PlatformAwareWidget(
        materialBuilder: (context) => TextField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w400,
            color: AppConstants.textColor,
            letterSpacing: -0.41,
          ),
          decoration: InputDecoration(
            hintText: placeholder,
            hintStyle: TextStyle(
              color: const Color.fromARGB(255, 173, 173, 173),
              fontSize: 17,
              fontWeight: FontWeight.w400,
              letterSpacing: -0.41,
            ),
            prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
            suffixIcon: suffixIcon != null 
                ? IconButton(
                    icon: Icon(suffixIcon),
                    onPressed: onSuffixIconPressed,
                  )
                : null,
                suffixIconColor: Colors.grey.shade400, // Change color of suffix icon on iOS men,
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
            fillColor: AppConstants.surfaceColor,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
            errorText: errorText,
          ),
          onChanged: onChanged,
          onSubmitted: onSubmitted,
        ),
        cupertinoBuilder: (context) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CupertinoTextField(
              controller: controller,
              obscureText: obscureText,
              keyboardType: keyboardType,
              placeholder: placeholder,
              placeholderStyle: TextStyle(
                color: AppConstants.getIconColor(context),
                fontSize: 17,
                fontWeight: FontWeight.w400,
                letterSpacing: -0.41,
              ),
              prefix: prefixIcon != null 
                  ? Padding(
                      padding: const EdgeInsets.only(left: 16),
                      child: Icon(
                        prefixIcon,
                        color: const Color.fromARGB(255, 158, 158, 158),
                      ),
                    )
                  : null,
              suffix: suffixIcon != null 
                  ? Padding(
                      padding: const EdgeInsets.only(right: 16),
                      child: GestureDetector(
                        onTap: onSuffixIconPressed,
                        child: Icon(
                          suffixIcon,
                          color: Colors.grey.shade400,
                        ),
                      ),
                    )
                  : null,
              padding:  EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              decoration: BoxDecoration(
                color: AppConstants.surfaceColor,
                border: Border.all(
                  color: errorText != null ? CupertinoColors.destructiveRed : Colors.grey.shade300,
                  width: 1.0,
                ),
                borderRadius: BorderRadius.circular(18.0),
              ),
            ),
            if (errorText != null)
              Padding(
                padding: const EdgeInsets.only(top: 6, left: 12),
                child: Text(
                  errorText!,
                  style: const TextStyle(
                    color: CupertinoColors.destructiveRed,
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    letterSpacing: -0.41,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// A platform-aware app bar that uses AppBar on Android and CupertinoNavigationBar on iOS
class PlatformAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final Widget? leading;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final bool automaticallyImplyLeading;

  const PlatformAppBar({
    super.key,
    required this.title,
    this.actions,
    this.leading,
    this.backgroundColor,
    this.foregroundColor,
    this.automaticallyImplyLeading = true,
  });

  @override
  Widget build(BuildContext context) {
    final isIOS = AppConstants.isIOS(context);
    
    return isIOS
        ? CupertinoNavigationBar(
            middle: Text(title),
            trailing: actions != null && actions!.isNotEmpty
                ? Row(
                    mainAxisSize: MainAxisSize.min,
                    children: actions!,
                  )
                : null,
            leading: leading,
            backgroundColor: backgroundColor ?? AppConstants.getCardColor(context),
            border: const Border(bottom: BorderSide(color: Colors.transparent)),
            automaticallyImplyLeading: automaticallyImplyLeading,
          )
        : AppBar(
            title: Text(
              title,
              style: TextStyle(color: AppConstants.primaryColor,fontWeight: FontWeight.w500), 
            ),
            centerTitle: true,
            actions: actions,
            leading: leading,
            backgroundColor: backgroundColor ?? Colors.transparent,
            elevation: 0,
            iconTheme: IconThemeData(color: foregroundColor ?? AppConstants.primaryColor),
            automaticallyImplyLeading: automaticallyImplyLeading,
          );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

/// A platform-aware dialog that uses AlertDialog on Android and CupertinoAlertDialog on iOS
class PlatformDialog extends StatelessWidget {
  final String title;
  final String message;
  final List<Widget>? actions;

  const PlatformDialog({
    super.key,  
    required this.title,
    required this.message,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return PlatformAwareWidget(
      materialBuilder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: actions,
      ),
      cupertinoBuilder: (context) => CupertinoAlertDialog(
        title: Text(title),
        content: Text(message),
        actions: actions ?? [],
      ),
    );
  }
}
