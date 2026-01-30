
class OrderItem {
  final String productId;
  final String productName;
  final double price;
  final int quantity;
  final String? specialInstructions;

  OrderItem({
    required this.productId,
    required this.productName,
    required this.price,
    required this.quantity,
    this.specialInstructions,
  });

  double get totalPrice => price * quantity;

  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'productName': productName,
      'price': price,
      'quantity': quantity,
      'specialInstructions': specialInstructions,
    };
  }

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      productId: json['productId'],
      productName: json['productName'],
      price: json['price'].toDouble(),
      quantity: json['quantity'],
      specialInstructions: json['specialInstructions'],
    );
  }
}

class DeliveryAddress {
  final String id;
  final String label;
  final String fullAddress;
  final String? landmark;
  final double? latitude;
  final double? longitude;
  final bool isDefault;

  DeliveryAddress({
    required this.id,
    required this.label,
    required this.fullAddress,
    this.landmark,
    this.latitude,
    this.longitude,
    this.isDefault = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'label': label,
      'fullAddress': fullAddress,
      'landmark': landmark,
      'latitude': latitude,
      'longitude': longitude,
      'isDefault': isDefault,
    };
  }

  factory DeliveryAddress.fromJson(Map<String, dynamic> json) {
    return DeliveryAddress(
      id: json['id'],
      label: json['label'],
      fullAddress: json['fullAddress'],
      landmark: json['landmark'],
      latitude: json['latitude']?.toDouble(),
      longitude: json['longitude']?.toDouble(),
      isDefault: json['isDefault'] ?? false,
    );
  }
}

class PaymentMethod {
  final String id;
  final String type; // 'card', 'wallet', 'cash'
  final String displayName;
  final String? lastFourDigits;
  final String? iconPath;
  final bool isDefault;

  PaymentMethod({
    required this.id,
    required this.type,
    required this.displayName,
    this.lastFourDigits,
    this.iconPath,
    this.isDefault = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'displayName': displayName,
      'lastFourDigits': lastFourDigits,
      'iconPath': iconPath,
      'isDefault': isDefault,
    };
  }

  factory PaymentMethod.fromJson(Map<String, dynamic> json) {
    return PaymentMethod(
      id: json['id'],
      type: json['type'],
      displayName: json['displayName'],
      lastFourDigits: json['lastFourDigits'],
      iconPath: json['iconPath'],
      isDefault: json['isDefault'] ?? false,
    );
  }
}

class Voucher {
  final String id;
  final String code;
  final String title;
  final String description;
  final double discountAmount;
  final double? discountPercentage;
  final double? minimumOrderAmount;
  final DateTime? expiryDate;
  final bool isPercentage;

  Voucher({
    required this.id,
    required this.code,
    required this.title,
    required this.description,
    this.discountAmount = 0,
    this.discountPercentage,
    this.minimumOrderAmount,
    this.expiryDate,
    this.isPercentage = false,
  });

  double calculateDiscount(double orderAmount) {
    if (minimumOrderAmount != null && orderAmount < minimumOrderAmount!) {
      return 0;
    }
    
    if (isPercentage && discountPercentage != null) {
      return orderAmount * (discountPercentage! / 100);
    }
    
    return discountAmount;
  }

  bool isValid() {
    if (expiryDate != null) {
      return DateTime.now().isBefore(expiryDate!);
    }
    return true;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'code': code,
      'title': title,
      'description': description,
      'discountAmount': discountAmount,
      'discountPercentage': discountPercentage,
      'minimumOrderAmount': minimumOrderAmount,
      'expiryDate': expiryDate?.toIso8601String(),
      'isPercentage': isPercentage,
    };
  }

  factory Voucher.fromJson(Map<String, dynamic> json) {
    return Voucher(
      id: json['id'],
      code: json['code'],
      title: json['title'],
      description: json['description'],
      discountAmount: json['discountAmount']?.toDouble() ?? 0,
      discountPercentage: json['discountPercentage']?.toDouble(),
      minimumOrderAmount: json['minimumOrderAmount']?.toDouble(),
      expiryDate: json['expiryDate'] != null ? DateTime.parse(json['expiryDate']) : null,
      isPercentage: json['isPercentage'] ?? false,
    );
  }
}

enum OrderStatus {
  pending,
  confirmed,
  preparing,
  outForDelivery,
  delivered,
  cancelled
}

class Order {
  final String id;
  final List<OrderItem> items;
  final DeliveryAddress deliveryAddress;
  final PaymentMethod paymentMethod;
  final DateTime orderTime;
  final DateTime? scheduledDeliveryTime;
  final String? specialInstructions;
  final double subtotal;
  final double deliveryFee;
  final double serviceFee;
  final double tax;
  final double discountAmount;
  final double totalAmount;
  final OrderStatus status;
  final String? trackingId;
  final Voucher? appliedVoucher;
  final int? estimatedDeliveryMinutes;
  final DateTime? dispatchDate;
  final DateTime? expectedDeliveryDate;
  final DateTime? actualDeliveryDate;

  Order({
    required this.id,
    required this.items,
    required this.deliveryAddress,
    required this.paymentMethod,
    required this.orderTime,
    this.scheduledDeliveryTime,
    this.specialInstructions,
    required this.subtotal,
    required this.deliveryFee,
    required this.serviceFee,
    required this.tax,
    required this.discountAmount,
    required this.totalAmount,
    this.dispatchDate,
    this.expectedDeliveryDate,
    this.actualDeliveryDate,
    this.status = OrderStatus.pending,
    this.trackingId,
    this.appliedVoucher,
    this.estimatedDeliveryMinutes,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'items': items.map((item) => item.toJson()).toList(),
      'deliveryAddress': deliveryAddress.toJson(),
      'paymentMethod': paymentMethod.toJson(),
      'orderTime': orderTime.toIso8601String(),
      'scheduledDeliveryTime': scheduledDeliveryTime?.toIso8601String(),
      'specialInstructions': specialInstructions,
      'subtotal': subtotal,
      'deliveryFee': deliveryFee,
      'serviceFee': serviceFee,
      'tax': tax,
      'discountAmount': discountAmount,
      'totalAmount': totalAmount,
      'status': status.toString(),
      'trackingId': trackingId,
      'appliedVoucher': appliedVoucher?.toJson(),
      'estimatedDeliveryMinutes': estimatedDeliveryMinutes,
    };
  }

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'],
      items: (json['items'] as List).map((item) => OrderItem.fromJson(item)).toList(),
      deliveryAddress: DeliveryAddress.fromJson(json['deliveryAddress']),
      paymentMethod: PaymentMethod.fromJson(json['paymentMethod']),
      orderTime: DateTime.parse(json['orderTime']),
      scheduledDeliveryTime: json['scheduledDeliveryTime'] != null 
          ? DateTime.parse(json['scheduledDeliveryTime']) 
          : null,
      specialInstructions: json['specialInstructions'],
      subtotal: json['subtotal'].toDouble(),
      deliveryFee: json['deliveryFee'].toDouble(),
      serviceFee: json['serviceFee'].toDouble(),
      tax: json['tax'].toDouble(),
      discountAmount: json['discountAmount'].toDouble(),
      totalAmount: json['totalAmount'].toDouble(),
      status: OrderStatus.values.firstWhere(
        (status) => status.toString() == json['status'],
        orElse: () => OrderStatus.pending,
      ),
      trackingId: json['trackingId'],
      appliedVoucher: json['appliedVoucher'] != null 
          ? Voucher.fromJson(json['appliedVoucher']) 
          : null,
      estimatedDeliveryMinutes: json['estimatedDeliveryMinutes'],
    );
  }
}