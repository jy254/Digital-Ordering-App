// lib/services/navigation_service.dart
import 'package:flutter/material.dart';
import 'package:vag2_app/views/auth/login_screen.dart';
import 'package:vag2_app/views/onboarding/onboarding_screen.dart';
import 'package:vag2_app/views/menu/menu_screen.dart';
import 'package:vag2_app/views/home/home_screen.dart';
import 'package:vag2_app/views/profile/profile_screen.dart';
import 'package:vag2_app/views/saved/saved_items_screen.dart';
import 'package:vag2_app/views/cart/cart_screen.dart';
import 'package:vag2_app/views/product/product_detail_screen.dart';
import 'package:vag2_app/views/about/about_screen.dart';
import 'package:vag2_app/views/contact/contact_screen.dart';
import 'package:vag2_app/views/faq/faq_screen.dart';
import 'package:vag2_app/views/help/help_screen.dart';
import 'package:vag2_app/views/privacy/privacy_screen.dart';
import 'package:vag2_app/views/terms/terms_screen.dart';
import 'package:vag2_app/models/product.dart';
import 'package:vag2_app/views/auth/register_screen.dart';
import 'package:vag2_app/views/auth/forgot_password_screen.dart';
import 'package:vag2_app/views/rating/rating_screen.dart';
import 'package:vag2_app/views/category/category_product_screen.dart';
import 'package:vag2_app/views/order/order_details_screen.dart';

// Add to imports at the top
// import 'package:vag2_app/views/checkout/checkout_screen.dart';
import 'package:vag2_app/views/order/order_tracking_screen.dart';
import 'package:vag2_app/views/profile/edit_profile_screen.dart';
import 'package:vag2_app/views/profile/addresses_screen.dart';
import 'package:vag2_app/views/profile/payment_methods_screen.dart';
import 'package:vag2_app/views/profile/order_history_screen.dart';
import 'package:vag2_app/views/profile/notifications_screen.dart';
// import 'package:vag2_app/views/profile/language_screen.dart';
import 'package:vag2_app/views/profile/appearance_screen.dart';

// Add these imports at the top with other admin imports
import 'package:vag2_app/views/admin/admin_dashboard_screen.dart';
import 'package:vag2_app/views/admin/admin_orders_screen.dart';
import 'package:vag2_app/views/admin/admin_deliveries_screen.dart';
import 'package:vag2_app/views/admin/admin_manage_screen.dart';
import 'package:vag2_app/views/admin/admin_profile_screen.dart';
// Add these new imports
import 'package:vag2_app/views/admin/admin_personal_info_screen.dart';
import 'package:vag2_app/views/admin/security_settings_screen.dart';
import 'package:vag2_app/views/admin/notification_preferences_screen.dart';
// import 'package:vag2_app/views/admin/privacy_settings_screen.dart';
import 'package:vag2_app/views/admin/help_support_screen.dart';

// Add these routes to AppRoutes class
class AppRoutes {
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String home = '/home';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String menu = '/menu';
  static const String profile = '/profile';
  static const String savedItems = '/saved-items';
  static const String cart = '/cart';
  static const String productDetail = '/product-detail';
  static const String about = '/about';
  static const String faq = '/faq';
  static const String terms = '/terms';
  static const String help = '/help';
  static const String privacy = '/privacy';
  static const String contact = '/contact';
  static const String rating = '/rating';
  static const String categoryProducts = '/category-products';
  // Remove this line:
  // static const String checkout = '/checkout';
  static const String orderTracking = '/order-tracking';
  static const String orderDetails = '/order-details';
  static const String editProfile = '/edit-profile';
  static const String addresses = '/addresses';
  static const String paymentMethods = '/payment-methods';
  static const String orderHistory = '/order-history';
  static const String notifications = '/notifications';
  static const String language = '/language';
  static const String appearance = '/appearance';
  static const String securitySettings = '/security-settings';
  
  // Add admin routes
  static const String adminDashboard = '/admin-dashboard';
  static const String adminOrders = '/admin-orders';
  static const String adminDeliveries = '/admin-deliveries';
  static const String adminManage = '/admin-manage';
  static const String adminProfile = '/admin-profile';
  // Add these new admin routes
  static const String adminPersonalInfo = '/admin-personal-info';
  static const String adminSecuritySettings = '/admin-security-settings';
  static const String adminNotificationPreferences = '/admin-notification-preferences';
  static const String adminPrivacySettings = '/admin-privacy-settings';
  static const String adminHelpSupport = '/admin-help-support';


}

// Add these methods to NavigationService class
class NavigationService {
  static final NavigationService _instance = NavigationService._internal();
  factory NavigationService() => _instance;
  NavigationService._internal();

  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  Future<dynamic> navigateTo(String routeName, {dynamic arguments}) {
    return navigatorKey.currentState!.pushNamed(routeName, arguments: arguments);
  }

  void goBack() {
    navigatorKey.currentState!.pop();
  }

  // Navigation methods
  void navigateToHome() {
    navigatorKey.currentState?.pushNamedAndRemoveUntil(
      AppRoutes.home,
      (route) => false,
    );
  }

  void navigateToCart() {
    navigatorKey.currentState?.pushNamed(AppRoutes.cart);
  }

  void navigateToProfile() {
    navigatorKey.currentState?.pushNamed(AppRoutes.profile);
  }

  void navigateToMenu() {
    navigatorKey.currentState?.pushNamed(AppRoutes.menu);
  }

  void navigateToSavedItems() {
    navigatorKey.currentState?.pushNamed(AppRoutes.savedItems);
  }


  void navigateToProductDetail(Product product) {
    navigatorKey.currentState?.pushNamed(
      AppRoutes.productDetail,
      arguments: product,
    );
  }

  // Remove this method:
  // void navigateToCheckout() {
  //   navigatorKey.currentState?.pushNamed(AppRoutes.checkout);
  // }

  void navigateToCategoryProducts(String categoryTitle, List<Product> products) {
    navigatorKey.currentState?.pushNamed(
      AppRoutes.categoryProducts,
      arguments: {
        'categoryTitle': categoryTitle,
        'products': products,
      },
    );
  }

  // Navigation with transition
  Future<dynamic> navigateWithTransition(Widget page, {bool replace = false}) {
    final route = PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOutQuart;
        var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
        var offsetAnimation = animation.drive(tween);
        return SlideTransition(position: offsetAnimation, child: child);
      },
    );
    
    if (replace) {
      return navigatorKey.currentState!.pushReplacement(route);
    } else {
      return navigatorKey.currentState!.push(route);
    }
  }

  // Replace with transition
  void replaceWithTransition(Widget page) {
    navigatorKey.currentState!.pushReplacement(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0);
          const end = Offset.zero;
          const curve = Curves.easeInOutQuart;
          var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
          var offsetAnimation = animation.drive(tween);
          return SlideTransition(position: offsetAnimation, child: child);
        },
      ),
    );
  }

  // Navigation methods for menu items
  Future<void> navigateToAbout() async {
    await navigatorKey.currentState?.pushNamed(AppRoutes.about);
  }

  Future<void> navigateToFAQ() async {
    await navigatorKey.currentState?.pushNamed(AppRoutes.faq);
  }

  Future<void> navigateToTerms() async {
    await navigatorKey.currentState?.pushNamed(AppRoutes.terms);
  }

  Future<void> navigateToHelp() async {
    await navigatorKey.currentState?.pushNamed(AppRoutes.help);
  }

  Future<void> navigateToPrivacy() async {
    await navigatorKey.currentState?.pushNamed(AppRoutes.privacy);
  }

  Future<void> navigateToContact() async {
    await navigatorKey.currentState?.pushNamed(AppRoutes.contact);
  }

  // Add this method to NavigationService class
  void logout() {
  // Clear any user data/tokens here
  navigatorKey.currentState?.pushNamedAndRemoveUntil(
    AppRoutes.login,
    (route) => false,
  );
  }
  
  // Profile-specific navigation methods
  Future<void> navigateToEditProfile() async {
    await navigatorKey.currentState?.pushNamed(AppRoutes.editProfile);
  }

  Future<void> navigateToAddresses() async {
    await navigatorKey.currentState?.pushNamed(AppRoutes.addresses);
  }

  Future<void> navigateToPaymentMethods() async {
    await navigatorKey.currentState?.pushNamed(AppRoutes.paymentMethods);
  }

  Future<void> navigateToOrderHistory() async {
    await navigatorKey.currentState?.pushNamed(AppRoutes.orderHistory);
  }

  Future<void> navigateToNotifications() async {
    await navigatorKey.currentState?.pushNamed(AppRoutes.notifications);
  }

  Future<void> navigateToLanguage() async {
    await navigatorKey.currentState?.pushNamed(AppRoutes.language);
  }

  Future<void> navigateToAppearance() async {
    await navigatorKey.currentState?.pushNamed(AppRoutes.appearance);
  }
  
  Future<void> navigateToSecuritySettings() async {
    await navigatorKey.currentState?.pushNamed(AppRoutes.securitySettings);
  }
  
  // Add this method to NavigationService class
  void navigateToHomeFromBottomNav() {
    navigatorKey.currentState?.pushNamedAndRemoveUntil(
      AppRoutes.home,
      (route) => false,
    );
  }
  
  void navigateToMenuFromBottomNav() {
    navigatorKey.currentState?.pushReplacementNamed(AppRoutes.menu);
  }
  
  void navigateToCartFromBottomNav() {
    navigatorKey.currentState?.pushReplacementNamed(AppRoutes.cart);
  }
  
  void navigateToSavedItemsFromBottomNav() {
    navigatorKey.currentState?.pushReplacementNamed(AppRoutes.savedItems);
  }
  
  void navigateToProfileFromBottomNav() {
    navigatorKey.currentState?.pushReplacementNamed(AppRoutes.profile);
  }
  
  // Add this method to NavigationService class
  Future<void> navigateToRating() async {
    await navigatorKey.currentState?.pushNamed(AppRoutes.rating);
  }
  
  // Add this method
  void navigateToOrderTracking({String? orderId}) {
    navigatorKey.currentState?.pushNamed(
      AppRoutes.orderTracking,
      arguments: orderId,
    );
  }
  
  // Add this method
  void navigateToOrderDetails({String? orderId}) {
    navigatorKey.currentState?.pushNamed(
      AppRoutes.orderDetails,
      arguments: orderId,
    );
  }

  // Add admin navigation methods after the existing navigation methods
  void navigateToAdminDashboard() {
    navigatorKey.currentState?.pushReplacementNamed(AppRoutes.adminDashboard);
  }

  void navigateToAdminOrders() {
    navigatorKey.currentState?.pushReplacementNamed(AppRoutes.adminOrders);
  }

  void navigateToAdminDeliveries() {
    navigatorKey.currentState?.pushReplacementNamed(AppRoutes.adminDeliveries);
  }

  void navigateToAdminManage() {
    navigatorKey.currentState?.pushReplacementNamed(AppRoutes.adminManage);
  }

  void navigateToAdminProfile() {
    navigatorKey.currentState?.pushReplacementNamed(AppRoutes.adminProfile);
  }
  
  // Add new admin navigation methods
  Future<void> navigateToAdminPersonalInfo() async {
    await navigatorKey.currentState?.pushNamed(AppRoutes.adminPersonalInfo);
  }
  
  Future<void> navigateToAdminSecuritySettings() async {
    await navigatorKey.currentState?.pushNamed(AppRoutes.adminSecuritySettings);
  }
  
  Future<void> navigateToAdminNotificationPreferences() async {
    await navigatorKey.currentState?.pushNamed(AppRoutes.adminNotificationPreferences);
  }
  
  Future<void> navigateToAdminPrivacySettings() async {
    await navigatorKey.currentState?.pushNamed(AppRoutes.adminPrivacySettings);
  }
  
  Future<void> navigateToAdminHelpSupport() async {
    await navigatorKey.currentState?.pushNamed(AppRoutes.adminHelpSupport);
  }

  // Generate route method (KEEP ONLY THIS ONE)
  Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case AppRoutes.onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case AppRoutes.menu:
        return MaterialPageRoute(builder: (_) => const MenuScreen());
      case AppRoutes.cart:
        return MaterialPageRoute(builder: (_) => const CartScreen());
      case AppRoutes.profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      case AppRoutes.savedItems:
        return MaterialPageRoute(builder: (_) => const SavedItemsScreen());
      case AppRoutes.about:
        return MaterialPageRoute(builder: (_) => const AboutScreen());
      case AppRoutes.contact:
        return MaterialPageRoute(builder: (_) => const ContactScreen());
      case AppRoutes.faq:
        final args = settings.arguments as Map<String, dynamic>?;
        final isAdminEditing = args?['isAdminEditing'] ?? false;
        return MaterialPageRoute(builder: (_) => FAQScreen(isAdminEditing: isAdminEditing));
      case AppRoutes.help:
        return MaterialPageRoute(builder: (_) => const HelpScreen());
      case AppRoutes.privacy:
        return MaterialPageRoute(builder: (_) => const PrivacyScreen());
      case AppRoutes.terms:
        return MaterialPageRoute(builder: (_) => const TermsScreen());
      case AppRoutes.register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      case AppRoutes.forgotPassword:
        return MaterialPageRoute(builder: (_) => const ForgotPasswordScreen());
      case AppRoutes.editProfile:
        return MaterialPageRoute(builder: (_) => const EditProfileScreen());
      case AppRoutes.addresses:
        return MaterialPageRoute(builder: (_) => const AddressesScreen());
      case AppRoutes.paymentMethods:
        return MaterialPageRoute(builder: (_) => const PaymentMethodsScreen());
      case AppRoutes.orderHistory:
        return MaterialPageRoute(builder: (_) => const OrderHistoryScreen());
      case AppRoutes.notifications:
        return MaterialPageRoute(builder: (_) => const NotificationsScreen());
      // case AppRoutes.language:
      //   return MaterialPageRoute(builder: (_) => const LanguageScreen());
      case AppRoutes.appearance:
        return MaterialPageRoute(builder: (_) => const AppearanceScreen());
      case AppRoutes.securitySettings:
        return MaterialPageRoute(builder: (_) => const SecuritySettingsScreen());
      case AppRoutes.productDetail:
        final product = settings.arguments as Product;
        return MaterialPageRoute(
          builder: (_) => ProductDetailScreen(product: product),
        );
      case AppRoutes.rating:
        return MaterialPageRoute(
          builder: (_) => const RatingScreen(),
          settings: settings,
        );
      case AppRoutes.categoryProducts:
        final args = settings.arguments as Map<String, dynamic>;
        final categoryTitle = args['categoryTitle'] as String;
        final products = args['products'] as List<Product>;
        return MaterialPageRoute(
          builder: (_) => CategoryProductsScreen(
            categoryTitle: categoryTitle,
            products: products,
          ),
        );
      case AppRoutes.orderTracking:
        final orderId = settings.arguments as String?;
        return MaterialPageRoute(
          builder: (_) => OrderTrackingScreen(orderId: orderId),
        );
      case AppRoutes.orderDetails:
        final orderId = settings.arguments as String?;
        return MaterialPageRoute(
          builder: (_) => OrderDetailsScreen(orderId: orderId),
        );
      
      // Add admin routes
      case AppRoutes.adminDashboard:
        return MaterialPageRoute(builder: (_) => const AdminDashboardScreen());
      case AppRoutes.adminOrders:
        return MaterialPageRoute(builder: (_) => const AdminOrdersScreen());
      case AppRoutes.adminDeliveries:
        return MaterialPageRoute(builder: (_) => const AdminDeliveriesScreen());
      case AppRoutes.adminManage:
        return MaterialPageRoute(builder: (_) => const AdminManageScreen());
      case AppRoutes.adminProfile:
        return MaterialPageRoute(builder: (_) => const AdminProfileScreen());
      // Add new admin routes
      case AppRoutes.adminPersonalInfo:
        return MaterialPageRoute(builder: (_) => const AdminPersonalInfoScreen());
      case AppRoutes.adminSecuritySettings:
        return MaterialPageRoute(builder: (_) => const SecuritySettingsScreen());
      case AppRoutes.adminNotificationPreferences:
        return MaterialPageRoute(builder: (_) => const NotificationPreferencesScreen());
      // case AppRoutes.adminPrivacySettings:
      //   return MaterialPageRoute(builder: (_) => const PrivacySettingsScreen());
      case AppRoutes.adminHelpSupport:
        return MaterialPageRoute(builder: (_) => const HelpSupportScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}

