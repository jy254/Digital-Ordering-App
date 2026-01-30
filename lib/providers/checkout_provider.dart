import 'package:flutter/foundation.dart';
import 'package:vag2_app/models/order.dart';

class CheckoutProvider extends ChangeNotifier {
  // Delivery addresses
  final List<DeliveryAddress> _addresses = [
    DeliveryAddress(
      id: '1',
      label: 'Home',
      fullAddress: '123 Main Street, Apartment 4B, New York, NY 10001',
      landmark: 'Near Central Park',
      isDefault: true,
    ),
    DeliveryAddress(
      id: '2',
      label: 'Office',
      fullAddress: '456 Business Ave, Suite 200, New York, NY 10002',
      landmark: 'Blue Glass Building',
    ),
  ];

  // Payment methods
  final List<PaymentMethod> _paymentMethods = [
    PaymentMethod(
      id: '1',
      type: 'card',
      displayName: 'Visa',
      lastFourDigits: '1234',
      isDefault: true,
    ),
    PaymentMethod(
      id: '2',
      type: 'wallet',
      displayName: 'PayPal',
    ),
    PaymentMethod(
      id: '3',
      type: 'cash',
      displayName: 'Cash on Delivery',
    ),
  ];

  // Available vouchers
  final List<Voucher> _availableVouchers = [
    Voucher(
      id: '1',
      code: 'SAVE10',
      title: '\$10 Off',
      description: 'Save \$10 on orders over \$50',
      discountAmount: 10,
      minimumOrderAmount: 50,
    ),
    Voucher(
      id: '2',
      code: 'FIRST20',
      title: '20% Off First Order',
      description: 'Get 20% off your first order',
      discountPercentage: 20,
      isPercentage: true,
      minimumOrderAmount: 25,
    ),
    Voucher(
      id: '3',
      code: 'FREESHIP',
      title: 'Free Delivery',
      description: 'Free delivery on any order',
      discountAmount: 5,
    ),
  ];

  DeliveryAddress? _selectedAddress;
  PaymentMethod? _selectedPaymentMethod;
  DateTime? _scheduledDeliveryTime;
  String? _scheduledTimeString; // Add this for string-based scheduled time
  String _specialInstructions = '';
  Voucher? _appliedVoucher;
  bool _isASAPDelivery = true;
  bool _isProcessingOrder = false;

  // Getters
  List<DeliveryAddress> get addresses => _addresses;
  List<PaymentMethod> get paymentMethods => _paymentMethods;
  List<Voucher> get availableVouchers => _availableVouchers;
  // Change these getters to return null when nothing is explicitly selected
  DeliveryAddress? get selectedAddress => _selectedAddress;
  PaymentMethod? get selectedPaymentMethod => _selectedPaymentMethod;
  DateTime? get scheduledDeliveryTime => _scheduledDeliveryTime;
  String? get scheduledTime => _scheduledTimeString; // Add this getter
  
  String? get selectedDeliveryTime {
    if (_isASAPDelivery) return 'ASAP (20-30 mins)';
    if (_scheduledTimeString != null) {
      return 'Schedule for later';
    }
    return null;
  }
  String get specialInstructions => _specialInstructions;
  Voucher? get appliedVoucher => _appliedVoucher;
  bool get isASAPDelivery => _isASAPDelivery;
  bool get isProcessingOrder => _isProcessingOrder;

  // Delivery fee calculation
  double get deliveryFee {
    if (_appliedVoucher?.code == 'FREESHIP') return 0;
    return 5.0; // Base delivery fee
  }

  // Service fee calculation (5% of subtotal)
  double calculateServiceFee(double subtotal) {
    return subtotal * 0.05;
  }

  // Tax calculation (8.5%)
  double calculateTax(double subtotal) {
    return subtotal * 0.085;
  }

  // Discount calculation
  double calculateDiscount(double subtotal) {
    if (_appliedVoucher == null) return 0;
    return _appliedVoucher!.calculateDiscount(subtotal);
  }

  // Total calculation
  double calculateTotal(double subtotal) {
    final serviceFee = calculateServiceFee(subtotal);
    final tax = calculateTax(subtotal);
    final discount = calculateDiscount(subtotal);
    return subtotal + deliveryFee + serviceFee + tax - discount;
  }

  // Add convenience getters for UI
  double get serviceFee => calculateServiceFee(0); // Will be overridden with actual subtotal
  double get taxAmount => calculateTax(0); // Will be overridden with actual subtotal
  double get discountAmount => calculateDiscount(0); // Will be overridden with actual subtotal
  double get totalAmount => 0; // Will be calculated with actual subtotal
  // Methods
  void selectAddress(DeliveryAddress address) {
    _selectedAddress = address;
    notifyListeners();
  }

  void selectPaymentMethod(PaymentMethod paymentMethod) {
    _selectedPaymentMethod = paymentMethod;
    notifyListeners();
  }

  void setDeliveryTime(String time) { // Change parameter type to String
    if (time == 'ASAP (20-30 mins)') {
      _isASAPDelivery = true;
      _scheduledDeliveryTime = null;
      _scheduledTimeString = null;
    } else {
      _isASAPDelivery = false;
    }
    notifyListeners();
  }
  
  void setScheduledTime(String? timeString) { // Add this method
    _scheduledTimeString = timeString;
    notifyListeners();
  }

  void setASAPDelivery(bool isASAP) {
    _isASAPDelivery = isASAP;
    if (isASAP) {
      _scheduledDeliveryTime = null;
    }
    notifyListeners();
  }

  void setSpecialInstructions(String instructions) {
    _specialInstructions = instructions;
    notifyListeners();
  }

  bool applyVoucher(String code) {
    final voucher = _availableVouchers.firstWhere(
      (v) => v.code.toLowerCase() == code.toLowerCase() && v.isValid(),
      orElse: () => throw Exception('Invalid or expired voucher code'),
    );
    
    _appliedVoucher = voucher;
    notifyListeners();
    return true;
  }

  void removeVoucher() {
    _appliedVoucher = null;
    notifyListeners();
  }

  void addAddress(DeliveryAddress address) {
    _addresses.add(address);
    notifyListeners();
  }

  void addPaymentMethod(PaymentMethod paymentMethod) {
    _paymentMethods.add(paymentMethod);
    notifyListeners();
  }

  // Order processing
  Future<Order> processOrder({
    required List<OrderItem> items,
    required double subtotal,
  }) async {
    _isProcessingOrder = true;
    notifyListeners();

    try {
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 2));

      final order = Order(
        id: 'ORD${DateTime.now().millisecondsSinceEpoch}',
        items: items,
        deliveryAddress: selectedAddress!,
        paymentMethod: selectedPaymentMethod!,
        orderTime: DateTime.now(),
        scheduledDeliveryTime: _scheduledDeliveryTime,
        specialInstructions: _specialInstructions.isNotEmpty ? _specialInstructions : null,
        subtotal: subtotal,
        deliveryFee: deliveryFee,
        serviceFee: calculateServiceFee(subtotal),
        tax: calculateTax(subtotal),
        discountAmount: calculateDiscount(subtotal),
        totalAmount: calculateTotal(subtotal),
        appliedVoucher: _appliedVoucher,
        estimatedDeliveryMinutes: _isASAPDelivery ? 30 : null,
        trackingId: 'TRK${DateTime.now().millisecondsSinceEpoch}',
      );

      // Reset checkout state
      _specialInstructions = '';
      _appliedVoucher = null;
      _scheduledDeliveryTime = null;
      _isASAPDelivery = true;
      
      _isProcessingOrder = false;
      notifyListeners();

      return order;
    } catch (e) {
      _isProcessingOrder = false;
      notifyListeners();
      rethrow;
    }
  }

  void reset() {
    _selectedAddress = null;
    _selectedPaymentMethod = null;
    _scheduledDeliveryTime = null;
    _specialInstructions = '';
    _appliedVoucher = null;
    _isASAPDelivery = true;
    _isProcessingOrder = false;
    notifyListeners();
  }

  // Add constructor to initialize with defaults
  CheckoutProvider() {
    // Auto-select first address and payment method if available
    if (_addresses.isNotEmpty) {
      _selectedAddress = _addresses.firstWhere(
        (addr) => addr.isDefault,
        orElse: () => _addresses.first,
      );
    }
    if (_paymentMethods.isNotEmpty) {
      _selectedPaymentMethod = _paymentMethods.firstWhere(
        (pm) => pm.isDefault,
        orElse: () => _paymentMethods.first,
      );
    }
  }
}
