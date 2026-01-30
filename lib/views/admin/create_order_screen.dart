import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';
import 'package:vag2_app/models/product.dart';
import 'package:vag2_app/models/order.dart';

// Enum to manage the delivery/pickup choice
enum DeliveryOption { delivery, pickup }

class CreateOrderScreen extends StatefulWidget {
  const CreateOrderScreen({super.key});

  @override
  State<CreateOrderScreen> createState() => _CreateOrderScreenState();
}

class _CreateOrderScreenState extends State<CreateOrderScreen> {
  final _formKey = GlobalKey<FormState>();
  final _customerNameController = TextEditingController();
  final _customerPhoneController = TextEditingController();
  final _customerEmailController = TextEditingController();
  final _addressController = TextEditingController();
  final _landmarkController = TextEditingController();
  final _specialInstructionsController = TextEditingController();
  
  List<OrderItem> _orderItems = [];
  List<Product> _availableProducts = [];
  String _selectedPaymentMethod = 'Cash on Delivery';
  bool _isLoading = false;
  
  // New state for delivery option
  DeliveryOption _selectedDeliveryOption = DeliveryOption.delivery;

  final List<String> _paymentMethods = [
    'Cash on Delivery',
    'Credit Card',
    'Debit Card',
    'Digital Wallet',
    'Bank Transfer'
  ];

  @override
  void initState() {
    super.initState();
    _loadAvailableProducts();
  }

  void _loadAvailableProducts() {
    // Generate dummy products for demonstration
    _availableProducts = [
      Product(
        id: '1', 
        name: 'Fresh Carrots', 
        image: 'assets/carrot.png', 
        price: 3.50, 
        unit: 'kg', 
        category: 'Vegetables', 
        description: 'Fresh organic carrots',
        currentStock: 50,
        minStock: 10,
        maxStock: 100,
        sku: 'VEG001',
        lastUpdated: DateTime.now(),
      ),
      Product(
        id: '2', 
        name: 'Green Broccoli', 
        image: 'assets/vegetable.png', 
        price: 4.20, 
        unit: 'kg', 
        category: 'Vegetables', 
        description: 'Fresh green broccoli',
        currentStock: 30,
        minStock: 5,
        maxStock: 50,
        sku: 'VEG002',
        lastUpdated: DateTime.now(),
      ),
      Product(
        id: '3', 
        name: 'Red Apples', 
        image: 'assets/apple.png', 
        price: 5.80, 
        unit: 'kg', 
        category: 'Fruits', 
        description: 'Sweet red apples',
        currentStock: 75,
        minStock: 15,
        maxStock: 100,
        sku: 'FRU001',
        lastUpdated: DateTime.now(),
      ),
      Product(
        id: '4', 
        name: 'Avocado', 
        image: 'assets/avo.png', 
        price: 2.90, 
        unit: 'piece', 
        category: 'Fruits', 
        description: 'Fresh avocado',
        currentStock: 40,
        minStock: 8,
        maxStock: 60,
        sku: 'FRU002',
        lastUpdated: DateTime.now(),
      ),
      Product(
        id: '5', 
        name: 'Pineapple', 
        image: 'assets/pineapple.png', 
        price: 6.50, 
        unit: 'piece', 
        category: 'Fruits', 
        description: 'Sweet pineapple',
        currentStock: 25,
        minStock: 5,
        maxStock: 40,
        sku: 'FRU003',
        lastUpdated: DateTime.now(),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.surfaceColor,
       appBar: PlatformAppBar(
        title: 'Create Order',

        backgroundColor: Colors.white, // Clean white app bar
        foregroundColor: AppConstants.textColor,
      ),
      body: Column(
        children: [
          Expanded(
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: AppDimensions.spacingMedium),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: AppDimensions.spacingSmall),
                    // Customer Information Section
                    _buildSectionHeader('Customer Information', Icons.person_outline),
                    const SizedBox(height: AppDimensions.spacingSmall),
                    _buildCustomerInfoSection(),
                    
                    const SizedBox(height: AppDimensions.spacingLarge),
                    
                    // NEW: Fulfilment Method Section
                    _buildSectionHeader('Fulfilment Method', Icons.delivery_dining_outlined),
                    const SizedBox(height: AppDimensions.spacingSmall),
                    _buildDeliveryOptionSelector(), // This is the updated widget

                    // CONDITIONAL: Delivery Address Section
                    if (_selectedDeliveryOption == DeliveryOption.delivery) ...[
                      const SizedBox(height: AppDimensions.spacingLarge),
                      _buildSectionHeader('Delivery Address', Icons.location_on_outlined),
                      const SizedBox(height: AppDimensions.spacingSmall),
                      _buildDeliveryAddressSection(),
                    ],
                    
                    const SizedBox(height: AppDimensions.spacingLarge),
                    
                    // Order Items Section
                    _buildSectionHeader('Order Items', Icons.shopping_cart_outlined),
                    const SizedBox(height: AppDimensions.spacingSmall),
                    _buildOrderItemsSection(),
                    
                    const SizedBox(height: AppDimensions.spacingLarge),
                    
                    // Order Details Section
                    _buildSectionHeader('Order Details', Icons.receipt_long_outlined),
                    const SizedBox(height: AppDimensions.spacingSmall),
                    _buildOrderDetailsSection(),
                    
                    const SizedBox(height: AppDimensions.spacingLarge),
                    
                    // Order Summary
                    _buildOrderSummary(),
                    
                    const SizedBox(height: AppDimensions.spacingXLarge),
                  ],
                ),
              ),
            ),
          ),
          _buildCreateOrderButton(),
        ],
      ),
    );
  }

  // --- STYLED HELPER WIDGETS ---

  InputDecoration _buildInputDecoration(String label, {IconData? icon}) {
    return InputDecoration(
      labelText: label,
      prefixIcon: icon != null ? Icon(icon, color: AppConstants.lightTextColor) : null,
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppConstants.primaryColor, width: 2.0),
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(left: AppDimensions.spacingXSmall),
      child: Row(
        children: [
          Icon(icon, color: AppConstants.primaryColor, size: 20),
          const SizedBox(width: AppDimensions.spacingSmall),
          Text(
            title,
            style: AppTextStyles.subheading.copyWith(color: AppConstants.textColor),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(Widget child) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.spacingMedium),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.08),
            spreadRadius: 4,
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }

  // --- FORM SECTIONS ---

  Widget _buildCustomerInfoSection() {
    return _buildCard(
      Column(
        children: [
          TextFormField(
            controller: _customerNameController,
            decoration: _buildInputDecoration('Customer Name *', icon: Icons.person),
            validator: (value) => (value == null || value.isEmpty) ? 'Please enter customer name' : null,
          ),
          const SizedBox(height: AppDimensions.spacingMedium),
          TextFormField(
            controller: _customerPhoneController,
            decoration: _buildInputDecoration('Phone Number *', icon: Icons.phone),
            keyboardType: TextInputType.phone,
            validator: (value) => (value == null || value.isEmpty) ? 'Please enter phone number' : null,
          ),
          const SizedBox(height: AppDimensions.spacingMedium),
          TextFormField(
            controller: _customerEmailController,
            decoration: _buildInputDecoration('Email (Optional)', icon: Icons.email),
            keyboardType: TextInputType.emailAddress,
          ),
        ],
      ),
    );
  }
  
  // NEW HELPER WIDGET for the option cards
  Widget _buildOptionCard({
    required IconData icon,
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: AppDimensions.spacingXSmall, horizontal: AppDimensions.spacingSmall),
        decoration: BoxDecoration(
          color: isSelected ? AppConstants.primaryColor.withOpacity(0.05) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppConstants.primaryColor : Colors.grey.shade300,
            width: isSelected ? 2.0 : 1.0,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 28,
              color: isSelected ? AppConstants.primaryColor : AppConstants.lightTextColor,
            ),
            // const SizedBox(height: AppDimensions.spacingXSmall),
            Text(
              title,
              style: AppTextStyles.bodyTextBold.copyWith(
                color: isSelected ? AppConstants.primaryColor : AppConstants.textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  // REDESIGNED WIDGET to use the new option cards
  Widget _buildDeliveryOptionSelector() {
    return Row(
      children: [
        Expanded(
          child: _buildOptionCard(
            icon: Icons.local_shipping_outlined,
            title: 'Delivery',
            isSelected: _selectedDeliveryOption == DeliveryOption.delivery,
            onTap: () {
              setState(() {
                _selectedDeliveryOption = DeliveryOption.delivery;
              });
            },
          ),
        ),
        const SizedBox(width: AppDimensions.spacingSmall),
        Expanded(
          child: _buildOptionCard(
            icon: Icons.storefront_outlined,
            title: 'Pick-up',
            isSelected: _selectedDeliveryOption == DeliveryOption.pickup,
            onTap: () {
              setState(() {
                _selectedDeliveryOption = DeliveryOption.pickup;
              });
            },
          ),
        ),
      ],
    );
  }


  Widget _buildDeliveryAddressSection() {
    return _buildCard(
      Column(
        children: [
          TextFormField(
            controller: _addressController,
            decoration: _buildInputDecoration('Full Address *', icon: Icons.home),
            maxLines: 3,
            validator: (value) {
              // Only validate if delivery is selected
              if (_selectedDeliveryOption == DeliveryOption.delivery && (value == null || value.isEmpty)) {
                return 'Please enter delivery address';
              }
              return null;
            },
          ),
          const SizedBox(height: AppDimensions.spacingMedium),
          TextFormField(
            controller: _landmarkController,
            decoration: _buildInputDecoration('Landmark (Optional)', icon: Icons.place),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderItemsSection() {
    return _buildCard(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (_orderItems.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: AppDimensions.spacingMedium),
                child: Column(
                  children: [
                    Icon(Icons.shopping_bag_outlined, size: 48, color: AppConstants.lightTextColor),
                    const SizedBox(height: AppDimensions.spacingSmall),
                    Text('No items in the order yet', style: AppTextStyles.bodyText.copyWith(color: AppConstants.lightTextColor)),
                    const SizedBox(height: AppDimensions.spacingMedium),
                    ElevatedButton.icon(
                      onPressed: _showAddItemDialog,
                      // icon: const Icon(Icons.add),
                      label: const Text('Add First Item'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppConstants.primaryColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            Column(
              children: [
                ..._orderItems.map((item) {
                  final index = _orderItems.indexOf(item);
                  return _buildOrderItemCard(item, index);
                }).toList(),
                const SizedBox(height: AppDimensions.spacingMedium),
                SizedBox(
                  width: double.infinity,
                  child: TextButton.icon(
                    onPressed: _showAddItemDialog,
                    icon: const Icon(Icons.add),
                    label: const Text('Add Another Item'),
                    style: TextButton.styleFrom(
                      foregroundColor: AppConstants.primaryColor,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(color: AppConstants.primaryColor.withOpacity(0.5)),
                      ),
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
  
  Widget _buildOrderItemCard(OrderItem item, int index) {
    final product = _availableProducts.firstWhere((p) => p.id == item.productId);

    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: AppDimensions.spacingSmall),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                product.image,
                width: 45,
                height: 45,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => 
                  Container(width: 45 ,height: 45, color: AppConstants.surfaceColor, child: Icon(Icons.image_not_supported)),
              ),
            ),
            const SizedBox(width:4),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.productName, style: AppTextStyles.bodyTextBold, maxLines: 1, overflow: TextOverflow.ellipsis,),
                  // const SizedBox(height: 9),
                  Text('RM${item.price.toStringAsFixed(2)} × ${item.quantity}', style: AppTextStyles.bodyText.copyWith(color: AppConstants.lightTextColor)),
                  if (item.specialInstructions != null && item.specialInstructions!.isNotEmpty) ...[
                    // const SizedBox(height: 4),
                    Text('Note: ${item.specialInstructions}', style: AppTextStyles.labelText.copyWith(color: AppConstants.secondaryColor, fontStyle: FontStyle.italic), maxLines: 1, overflow: TextOverflow.ellipsis,),
                  ],
                ],
              ),
            ),
            const SizedBox(width: AppDimensions.spacingSmall),
            Column(
  crossAxisAlignment: CrossAxisAlignment.end,
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    Text(
      'RM${(item.price * item.quantity).toStringAsFixed(2)}',
      style: AppTextStyles.bodyTextBold.copyWith(
        color: AppConstants.primaryColor,
        fontSize: 16, // Made the price slightly larger
      ),
    ),
    const SizedBox(height: 8), // Added some space for balance

    // --- NEW, NICER BUTTON GROUP ---
    Container(
      height: 36, // A consistent height for the button group
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 252, 252, 252),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            onPressed: () => _editOrderItem(index),
            icon: const Icon(Icons.edit_outlined, size: 18, color: AppConstants.textColor),
            constraints: const BoxConstraints(),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            tooltip: 'Edit Item',
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: VerticalDivider(width: 1, color: Colors.grey.shade300),
          ),
          IconButton(
            onPressed: () => _removeOrderItem(index, item),

            icon: const Icon(Icons.delete_outline, size: 18, color: AppConstants.errorColor),
            constraints: const BoxConstraints(),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            tooltip: 'Remove Item',
          ),
        ],
      ),
    )
  ],
)
          ],
        ),
      ),
    );
  }

  // MODIFIED WIDGET (Priority removed)
  Widget _buildOrderDetailsSection() {
    return _buildCard(
      Column(
        children: [
          DropdownButtonFormField<String>(
            value: _selectedPaymentMethod,
            decoration: _buildInputDecoration('Payment Method', icon: Icons.payment),
            items: _paymentMethods.map((method) => DropdownMenuItem(value: method, child: Text(method))).toList(),
            onChanged: (value) => setState(() => _selectedPaymentMethod = value!),
          ),
          const SizedBox(height: AppDimensions.spacingMedium),
          TextFormField(
            controller: _specialInstructionsController,
            decoration: _buildInputDecoration('Special Instructions (Optional)', icon: Icons.note_add),
            maxLines: 3,
          ),
        ],
      ),
    );
  }

  Widget _buildOrderSummary() {
    final subtotal = _calculateSubtotal();
    // Delivery fee is now conditional
    final deliveryFee = _selectedDeliveryOption == DeliveryOption.delivery ? 5.0 : 0.0;
    final total = subtotal + deliveryFee;
    
    return _buildCard(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Order Summary', style: AppTextStyles.subheading),
          const SizedBox(height: AppDimensions.spacingMedium),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Subtotal (${_orderItems.length} items)', style: AppTextStyles.bodyText),
              Text('RM${subtotal.toStringAsFixed(2)}', style: AppTextStyles.bodyText),
            ],
          ),
          const SizedBox(height: AppDimensions.spacingSmall),
          // Conditionally show delivery fee
          if (_selectedDeliveryOption == DeliveryOption.delivery)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Delivery Fee', style: AppTextStyles.bodyText),
                Text('RM${deliveryFee.toStringAsFixed(2)}', style: AppTextStyles.bodyText),
              ],
            ),
          const Divider(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total', style: AppTextStyles.bodyTextBold.copyWith(fontSize: 18)),
              Text('RM${total.toStringAsFixed(2)}', style: AppTextStyles.bodyTextBold.copyWith(fontSize: 18, color: AppConstants.primaryColor)),
            ],
          ),
        ],
      ),
    );
  }
  
  Widget _buildCreateOrderButton() {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.spacingMedium).copyWith(top: AppDimensions.spacingSmall),
      decoration: BoxDecoration(
        color: AppConstants.surfaceColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          )
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: _isLoading ? null : _saveOrder,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppConstants.primaryColor,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: AppDimensions.spacingSmall),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          ),
          child: _isLoading
              ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 3, color: Colors.white))
              : Text('Create Order', style: AppTextStyles.subheading.copyWith(color: Colors.white)),
        ),
      ),
    );
  }

  // --- LOGIC METHODS ---

  double _calculateSubtotal() {
    return _orderItems.fold(0.0, (sum, item) => sum + (item.price * item.quantity));
  }

  void _showAddItemDialog() {
    showDialog(
      context: context,
      builder: (context) => _AddItemDialog(
        availableProducts: _availableProducts,
        onItemAdded: (item) {
          setState(() { _orderItems.add(item); });
        },
      ),
    );
  }

  void _editOrderItem(int index) {
    showDialog(
      context: context,
      builder: (context) => _EditItemDialog(
        orderItem: _orderItems[index],
        onItemUpdated: (updatedItem) {
          setState(() { _orderItems[index] = updatedItem; });
        },
      ),
    );
  }

  void _removeOrderItem(int index, OrderItem item) async {
  // Show a confirmation dialog before removing the item
  final bool? confirmed = await showDialog<bool>(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Remove Item?'),
        content: Text('Are you sure you want to remove ${item.productName} from the order?'),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(context).pop(false), // Dismiss and return false
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true), // Dismiss and return true
            child: Text(
              'Remove',
              style: TextStyle(color: AppConstants.errorColor),
            ),
          ),
        ],
      );
    },
  );

  if (confirmed == true) {
    setState(() { _orderItems.removeAt(index); });
  }
}


  void _saveOrder() async {
    if (!_formKey.currentState!.validate()) return;
    
    if (_orderItems.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please add at least one item to the order'), backgroundColor: Colors.red));
      return;
    }

    setState(() { _isLoading = true; });

    try {
      await Future.delayed(const Duration(seconds: 2)); // Simulate API call

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Order created successfully!'), backgroundColor: AppConstants.successColor));
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to create order: $e'), backgroundColor: AppConstants.errorColor));
      }
    } finally {
      if (mounted) {
        setState(() { _isLoading = false; });
      }
    }
  }

  @override
  void dispose() {
    _customerNameController.dispose();
    _customerPhoneController.dispose();
    _customerEmailController.dispose();
    _addressController.dispose();
    _landmarkController.dispose();
    _specialInstructionsController.dispose();
    super.dispose();
  }
}

// --- DIALOG WIDGETS ---

// REPLACE the entire _AddItemDialog class with this new version:
class _AddItemDialog extends StatefulWidget {
  final List<Product> availableProducts;
  final Function(OrderItem) onItemAdded;

  const _AddItemDialog({required this.availableProducts, required this.onItemAdded});

  @override
  State<_AddItemDialog> createState() => _AddItemDialogState();
}

class _AddItemDialogState extends State<_AddItemDialog> {
  Product? _selectedProduct;
  int _quantity = 1;
  final _specialInstructionsController = TextEditingController();

  // Helper to maintain consistent input style
  InputDecoration _dialogInputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: AppConstants.surfaceColor, // A slightly off-white color
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppConstants.primaryColor, width: 2.0),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.0)),
      elevation: 5,
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.spacingMedium),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- DIALOG HEADER ---
              Text(
                'Add Item to Order',
                style: AppTextStyles.subheading.copyWith(fontSize: 20),
              ),
              const SizedBox(height: AppDimensions.spacingLarge),

              // --- PRODUCT SELECTOR ---
              DropdownButtonFormField<Product>(
                value: _selectedProduct,
                isExpanded: true,
                decoration: _dialogInputDecoration('Select Product'),
                items: widget.availableProducts.map((product) {
                  return DropdownMenuItem(
                    value: product,
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: Image.asset(product.image, width: 30, height: 30, fit: BoxFit.cover),
                        ),
                        const SizedBox(width: 10),
                        Expanded(child: Text(product.name, overflow: TextOverflow.ellipsis)),
                        Text('RM${product.price.toStringAsFixed(2)}', style: AppTextStyles.bodyText.copyWith(color: AppConstants.lightTextColor)),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (value) => setState(() => _selectedProduct = value),
              ),
              const SizedBox(height: AppDimensions.spacingMedium),

              // --- QUANTITY SELECTOR ---
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Quantity', style: AppTextStyles.bodyTextBold),
                  Container(
                    decoration: BoxDecoration(
                      color: AppConstants.surfaceColor,
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: _quantity > 1 ? () => setState(() => _quantity--) : null,
                          icon: const Icon(Icons.remove, size: 18),
                          constraints: const BoxConstraints(),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        ),
                        Text(_quantity.toString(), style: AppTextStyles.bodyTextBold.copyWith(fontSize: 16)),
                        IconButton(
                          onPressed: () => setState(() => _quantity++),
                          icon: const Icon(Icons.add, size: 18),
                          constraints: const BoxConstraints(),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppDimensions.spacingMedium),

              // --- SPECIAL INSTRUCTIONS ---
              TextFormField(
                controller: _specialInstructionsController,
                decoration: _dialogInputDecoration('Special Instructions (Optional)'),
                maxLines: 2,
                textCapitalization: TextCapitalization.sentences,
              ),
              const SizedBox(height: AppDimensions.spacingLarge),

              // --- ACTION BUTTONS ---
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: AppDimensions.spacingSmall),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _selectedProduct != null ? _addItem : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppConstants.primaryColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Add'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _addItem() {
    if (_selectedProduct != null) {
      final orderItem = OrderItem(
        productId: _selectedProduct!.id,
        productName: _selectedProduct!.name,
        price: _selectedProduct!.price,
        quantity: _quantity,
        specialInstructions: _specialInstructionsController.text.trim(),
      );
      widget.onItemAdded(orderItem);
      Navigator.pop(context);
    }
  }

  @override
  void dispose() {
    _specialInstructionsController.dispose();
    super.dispose();
  }
}

// REPLACE the entire _EditItemDialog class with this new version:
class _EditItemDialog extends StatefulWidget {
  final OrderItem orderItem;
  final Function(OrderItem) onItemUpdated;

  const _EditItemDialog({required this.orderItem, required this.onItemUpdated});

  @override
  State<_EditItemDialog> createState() => _EditItemDialogState();
}

class _EditItemDialogState extends State<_EditItemDialog> {
  late int _quantity;
  late TextEditingController _specialInstructionsController;

  @override
  void initState() {
    super.initState();
    _quantity = widget.orderItem.quantity;
    _specialInstructionsController = TextEditingController(text: widget.orderItem.specialInstructions ?? '');
  }
  
  // Helper to maintain consistent input style
  InputDecoration _dialogInputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: AppConstants.surfaceColor,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppConstants.primaryColor, width: 2.0),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.0)),
      elevation: 5,
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.spacingMedium),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- DIALOG HEADER ---
              Text(
                'Edit Item',
                style: AppTextStyles.subheading.copyWith(fontSize: 20),
              ),
              Text(
                widget.orderItem.productName,
                style: AppTextStyles.bodyText.copyWith(color: AppConstants.lightTextColor),
              ),
              const SizedBox(height: AppDimensions.spacingLarge),
              
              // --- QUANTITY SELECTOR ---
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Quantity', style: AppTextStyles.bodyTextBold),
                  Container(
                    decoration: BoxDecoration(
                      color: AppConstants.surfaceColor,
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: _quantity > 1 ? () => setState(() => _quantity--) : null,
                          icon: const Icon(Icons.remove, size: 18),
                          constraints: const BoxConstraints(),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        ),
                        Text(_quantity.toString(), style: AppTextStyles.bodyTextBold.copyWith(fontSize: 16)),
                        IconButton(
                          onPressed: () => setState(() => _quantity++),
                          icon: const Icon(Icons.add, size: 18),
                          constraints: const BoxConstraints(),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppDimensions.spacingMedium),
              
              // --- SPECIAL INSTRUCTIONS ---
              TextFormField(
                controller: _specialInstructionsController,
                decoration: _dialogInputDecoration('Special Instructions (Optional)'),
                maxLines: 2,
                textCapitalization: TextCapitalization.sentences,
              ),
              const SizedBox(height: AppDimensions.spacingLarge),

              // --- ACTION BUTTONS ---
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: AppDimensions.spacingSmall),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _updateItem,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppConstants.primaryColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Update'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _updateItem() {
    final updatedItem = OrderItem(
      productId: widget.orderItem.productId,
      productName: widget.orderItem.productName,
      price: widget.orderItem.price,
      quantity: _quantity,
      specialInstructions: _specialInstructionsController.text.trim(),
    );
    widget.onItemUpdated(updatedItem);
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _specialInstructionsController.dispose();
    super.dispose();
  }
}