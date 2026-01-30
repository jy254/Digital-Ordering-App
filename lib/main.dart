import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/services/navigation_service.dart';
import 'package:vag2_app/core/themes.dart';
import 'package:vag2_app/providers/cart_provider.dart';
import 'package:vag2_app/providers/checkout_provider.dart';
import 'package:vag2_app/providers/saved_items_provider.dart';
import 'package:vag2_app/providers/theme_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // Add a global key for ScaffoldMessenger
  static final GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => CheckoutProvider()),
        ChangeNotifierProvider(create: (context) => SavedItemsProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            title: AppConstants.appName,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme(context),
            darkTheme: AppTheme.darkTheme(context),
            themeMode: themeProvider.themeMode,
            navigatorKey: NavigationService().navigatorKey,
            scaffoldMessengerKey: scaffoldMessengerKey,
            initialRoute: AppRoutes.onboarding,
            onGenerateRoute: NavigationService().generateRoute,
          );
        },
      ),
    );
  }
}
  