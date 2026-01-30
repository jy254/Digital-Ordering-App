import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';
import 'package:vag2_app/models/product.dart';

class AddProductScreen extends StatefulWidget {
  final Product? product;
  final String? category;

  const AddProductScreen({super.key, this.product, this.category});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _originalPriceController = TextEditingController();
  final _stockController = TextEditingController();
  final _minStockController = TextEditingController();
  final _maxStockController = TextEditingController();
  final _skuController = TextEditingController();

  String _selectedCategory = 'Fruits';
  String _selectedUnit = 'kg';
  // --- FIX --- The variable was renamed from _selectedImage
  String? _selectedAssetImage = 'assets/apple.png';
  bool _isHotDeal = false;
  bool _isSaving = false;

  // State variable for the uploaded image file
  File? _imageFile;

  final List<String> _categories = ['Fruits', 'Vegetables', 'Dairy', 'Meat', 'Beverages'];
  final List<String> _units = ['kg', 'piece', 'liter', 'gram', 'pack'];
  final List<String> _availableImages = [
    'assets/apple.png', 'assets/carrot.png', 'assets/vegetable.png', 'assets/avo.png', 'assets/pineapple.png',
  ];

  bool get _isEditing => widget.product != null;

  @override
  void initState() {
    super.initState();
    if (widget.category != null) {
      _selectedCategory = widget.category!;
    }
    if (_isEditing) {
      _populateFields();
    }
  }

  void _populateFields() {
    final product = widget.product!;
    _nameController.text = product.name;
    _descriptionController.text = product.description;
    _priceController.text = product.price.toString();
    _originalPriceController.text = product.originalPrice?.toString() ?? '';
    _stockController.text = product.currentStock.toString();
    _minStockController.text = product.minStock.toString();
    _maxStockController.text = product.maxStock.toString();
    _skuController.text = product.sku;
    _selectedCategory = product.category;
    _selectedUnit = product.unit;
    // --- FIX --- Use the new variable name here
    _selectedAssetImage = product.image;
    _isHotDeal = product.isHotDeal;
  }
  
  Future<void> _pickImage(ImageSource source) async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? pickedFile = await picker.pickImage(source: source);

      if (pickedFile != null) {
        setState(() {
          _imageFile = File(pickedFile.path);
          _selectedAssetImage = null; // Clear asset image selection
        });
      }
    } catch (e) {
      if(mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to pick image: $e')),
        );
      }
    }
  }

  void _showImageSourceDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Image Source'),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: const Text('Choose from Gallery'),
              onTap: () {
                Navigator.of(context).pop();
                _pickImage(ImageSource.gallery);
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt_outlined),
              title: const Text('Take a Photo'),
              onTap: () {
                Navigator.of(context).pop();
                _pickImage(ImageSource.camera);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.surfaceColor,
      appBar: PlatformAppBar(
        title: _isEditing ? 'Edit Product' : 'Add Product',
        backgroundColor: Colors.white,
        foregroundColor: AppConstants.textColor,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(AppDimensions.spacingSmall),
          children: [
            _buildImageSelectionSection(),
            const SizedBox(height: AppDimensions.spacingSmall),

            _buildSectionCard('Basic Information', Icons.info_outline_rounded, [
              _buildTextField(controller: _nameController, label: 'Product Name', icon: Icons.shopping_bag_outlined, validator: (v) => v!.isEmpty ? 'Please enter product name' : null),
              const SizedBox(height: AppDimensions.spacingSmall),
              _buildTextField(controller: _descriptionController, label: 'Description', icon: Icons.description_outlined, maxLines: 3, validator: (v) => v!.isEmpty ? 'Please enter description' : null),
              const SizedBox(height: AppDimensions.spacingSmall),
              Row(children: [
                Expanded(child: _buildDropdown(value: _selectedCategory, label: 'Category', icon: Icons.category_outlined, items: _categories, onChanged: (v) => setState(() => _selectedCategory = v!))),
                const SizedBox(width: AppDimensions.spacingSmall),
                Expanded(child: _buildDropdown(value: _selectedUnit, label: 'Unit', icon: Icons.straighten_outlined, items: _units, onChanged: (v) => setState(() => _selectedUnit = v!))),
              ]),
            ]),
            const SizedBox(height: AppDimensions.spacingSmall),

            _buildSectionCard('Pricing', Icons.attach_money_rounded, [
              _buildTextField(controller: _priceController, label: 'Price (RM)', icon: Icons.price_change, keyboardType: TextInputType.number, validator: (v) => v!.isEmpty ? 'Please enter price' : null),
              const SizedBox(height: AppDimensions.spacingSmall),
              _buildHotDealSwitch(),
              if (_isHotDeal) ...[
                const SizedBox(height: 16),
                _buildTextField(controller: _originalPriceController, label: 'Original Price (RM)', icon: Icons.price_change_outlined, keyboardType: TextInputType.number, validator: (v) => _isHotDeal && v!.isEmpty ? 'Please enter original price' : null),
              ],
            ]),
            const SizedBox(height: AppDimensions.spacingLarge),

            _buildSectionCard('Stock Management', Icons.inventory_outlined, [
              _buildTextField(controller: _skuController, label: 'SKU', icon: Icons.qr_code_outlined, validator: (v) => v!.isEmpty ? 'Please enter SKU' : null),
              const SizedBox(height: AppDimensions.spacingSmall),
              Row(children: [
                Expanded(child: _buildTextField(controller: _stockController, label: 'Cur. Stock', icon: Icons.inventory_2_outlined, keyboardType: TextInputType.number, validator: (v) => v!.isEmpty ? 'Please enter current stock' : null)),
                const SizedBox(width: AppDimensions.spacingSmall),
                Expanded(child: _buildTextField(controller: _minStockController, label: 'Min Stock', icon: Icons.trending_down_outlined, keyboardType: TextInputType.number, validator: (v) => v!.isEmpty ? 'Please enter min stock' : null)),
              ]),
              const SizedBox(height: AppDimensions.spacingSmall),
              _buildTextField(controller: _maxStockController, label: 'Max Stock', icon: Icons.trending_up_outlined, keyboardType: TextInputType.number, validator: (v) => v!.isEmpty ? 'Please enter max stock' : null),
            ]),
            const SizedBox(height: AppDimensions.spacingMedium),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _isSaving ? null : _saveProduct,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppConstants.primaryColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
                child: _isSaving
                    ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                    : Text(_isEditing ? 'Update Product' : 'Save Product', style: AppTextStyles.bodyText.copyWith(color: Colors.white, fontWeight: FontWeight.w600)),
              ),
            ),
            const SizedBox(height: AppDimensions.spacingLarge),
          ],
        ),
      ),
    );
  }

  Widget _buildImageSelectionSection() {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.spacingMedium),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            spreadRadius: 0,
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.image_outlined, color: AppConstants.primaryColor, size: 20),
              const SizedBox(width: AppDimensions.spacingSmall),
              Text('Product Image', style: AppTextStyles.subheading.copyWith(fontWeight: FontWeight.w600, color: AppConstants.textColor)),
            ],
          ),
          const SizedBox(height: AppDimensions.spacingSmall),
          Center(
            child: Container(
              width: 140, height: 140,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
                border: Border.all(color: AppConstants.primaryColor.withOpacity(0.3), width: 2),
                boxShadow: [
                  BoxShadow(color: AppConstants.primaryColor.withOpacity(0.1), spreadRadius: 0, blurRadius: 8, offset: const Offset(0, 2)),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context) - 2),
                child: _imageFile != null
                    ? Image.file(_imageFile!, fit: BoxFit.cover)
                    : Image.asset(
                        // --- FIX --- Use the new variable name here
                        _selectedAssetImage ?? 'assets/apple.png', 
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          color: Colors.grey[100],
                          child: const Icon(Icons.image_not_supported_outlined, color: AppConstants.lightTextColor, size: 40),
                        ),
                      ),
              ),
            ),
          ),
          const SizedBox(height: AppDimensions.spacingSmall),
          Text('Choose an image or upload your own:', style: AppTextStyles.bodyText.copyWith(fontWeight: FontWeight.w500)),
          const SizedBox(height: AppDimensions.spacingSmall),
          SizedBox(
            height: 70,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _availableImages.length + 1,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return _buildImageUploadButton();
                }
                final image = _availableImages[index - 1];
                // --- FIX --- Use the new variable name here
                final isSelected = image == _selectedAssetImage;
                return GestureDetector(
                  onTap: () => setState(() {
                    // --- FIX --- Use the new variable name here
                    _selectedAssetImage = image;
                    _imageFile = null; 
                  }),
                  child: Container(
                    width: 70, height: 70,
                    margin: const EdgeInsets.only(right: AppDimensions.spacingSmall),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
                      border: Border.all(
                        color: isSelected ? AppConstants.primaryColor : Colors.grey.shade300,
                        width: isSelected ? 2 : 1,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context) - 1),
                      child: Image.asset(image, fit: BoxFit.cover),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImageUploadButton() {
    return GestureDetector(
      onTap: _showImageSourceDialog,
      child: Container(
        width: 70, height: 70,
        margin: const EdgeInsets.only(right: AppDimensions.spacingSmall),
        child: DottedBorder(
          color: AppConstants.lightTextColor,
          strokeWidth: 1,
          radius: Radius.circular(AppConstants.getPlatformBorderRadius(context)),
          dashPattern: const [4, 4],
          child: const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.add_photo_alternate_outlined, color: AppConstants.lightTextColor),
                SizedBox(height: 4),
                Text('Upload', style: TextStyle(fontSize: 10, color: AppConstants.lightTextColor)),
              ],
            ),
          ),
        ),
      ),
    );
  }
  
  Widget _buildHotDealSwitch() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.spacingMedium, vertical: AppDimensions.spacingSmall),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Icon(
            Icons.local_fire_department_outlined,
            color: _isHotDeal ? AppConstants.primaryColor : AppConstants.lightTextColor,
            size: 20,
          ),
          const SizedBox(width: AppDimensions.spacingSmall),
          Expanded(
            child: Text(
              'Hot Deal',
              style: AppTextStyles.bodyText.copyWith(
                color: _isHotDeal ? AppConstants.primaryColor : AppConstants.textColor,
                fontWeight: _isHotDeal ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ),
          Switch.adaptive(
            value: _isHotDeal,
            onChanged: (value) => setState(() => _isHotDeal = value),
            activeColor: AppConstants.primaryColor,
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard(String title, IconData icon, List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.spacingMedium),
      decoration: BoxDecoration(
        color:AppConstants.backgroundColor,
        borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            spreadRadius: 0,
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppConstants.primaryColor, size: 20),
              const SizedBox(width: AppDimensions.spacingSmall),
              Text(
                title,
                style: AppTextStyles.subheading.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppConstants.textColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.spacingSmall),
          ...children,
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      validator: validator,
      style: AppTextStyles.bodyText,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: AppTextStyles.bodyText.copyWith(color: AppConstants.lightTextColor),
        prefixIcon: Icon(icon, color: AppConstants.lightTextColor, size: 20),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
          borderSide: const BorderSide(color: AppConstants.primaryColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
          borderSide: const BorderSide(color: AppConstants.errorColor),
        ),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.all(AppDimensions.spacingSmall),
      ),
    );
  }

  Widget _buildDropdown({
    required String value,
    required String label,
    required IconData icon,
    required List<String> items,
    required void Function(String?) onChanged,
  }) {
    return DropdownButtonFormField<String>(
      // padding: const EdgeInsets.symmetric(horizontal: 0),
      value: value,
      style: AppTextStyles.bodyText,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: AppTextStyles.bodyText.copyWith(color: AppConstants.lightTextColor),
        // prefixIcon: Icon(icon, color: AppConstants.lightTextColor, size: 20),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
          borderSide: const BorderSide(color: AppConstants.primaryColor, width: 2),
        ),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.spacingSmall,
          vertical: AppDimensions.spacingSmall,
        ),
      ),
      items: items.map((item) => DropdownMenuItem(value: item, child: Text(item, style: AppTextStyles.bodyText))).toList(),
      onChanged: onChanged,
    );
  }

  Future<void> _saveProduct() async {
    if (_formKey.currentState!.validate()) {
      if (_selectedAssetImage == null && _imageFile == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please select or upload a product image.'), 
            backgroundColor: AppConstants.errorColor
          ),
        );
        return;
      }

      setState(() => _isSaving = true);
      
      try {
        // Simulate API call delay
        await Future.delayed(const Duration(seconds: 1));
        
        // Create or update the Product object
        final product = Product(
          lastUpdated: DateTime.now(),
          id: _isEditing ? widget.product!.id : DateTime.now().millisecondsSinceEpoch.toString(),
          name: _nameController.text.trim(),
          image: _selectedAssetImage ?? _imageFile?.path ?? 'assets/apple.png',
          price: double.parse(_priceController.text),
          unit: _selectedUnit,
          category: _selectedCategory,
          description: _descriptionController.text.trim(),
          isHotDeal: _isHotDeal,
          originalPrice: _isHotDeal && _originalPriceController.text.isNotEmpty 
              ? double.parse(_originalPriceController.text) 
              : null,
          currentStock: int.parse(_stockController.text),
          minStock: int.parse(_minStockController.text),
          maxStock: int.parse(_maxStockController.text),
          sku: _skuController.text.trim(),
        );
        
        // Return the product to the previous screen
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  const Icon(Icons.check_circle_outline, color: Colors.white, size: 20),
                  const SizedBox(width: AppDimensions.spacingSmall),
                  Text(
                    _isEditing ? 'Product updated successfully!' : 'Product added successfully!', 
                    style: AppTextStyles.bodyText.copyWith(
                      color: Colors.white, 
                      fontWeight: FontWeight.w500
                    )
                  ),
                ]
              ),
              backgroundColor: AppConstants.successColor,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context))
              ),
              margin: const EdgeInsets.all(AppDimensions.spacingMedium),
            ),
          );
          
          // Return the product to the calling screen
          Navigator.pop(context, product);
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  const Icon(Icons.error_outline, color: Colors.white, size: 20),
                  const SizedBox(width: AppDimensions.spacingSmall),
                  Text(
                    'Failed to save product. Please try again.', 
                    style: AppTextStyles.bodyText.copyWith(
                      color: Colors.white, 
                      fontWeight: FontWeight.w500
                    )
                  ),
                ]
              ),
              backgroundColor: AppConstants.errorColor,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context))
              ),
              margin: const EdgeInsets.all(AppDimensions.spacingMedium),
            ),
          );
        }
      } finally {
        if (mounted) {
          setState(() => _isSaving = false);
        }
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _originalPriceController.dispose();
    _stockController.dispose();
    _minStockController.dispose();
    _maxStockController.dispose();
    _skuController.dispose();
    super.dispose();
  }
}