import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';

class AddDriverScreen extends StatefulWidget {
  final Map<String, dynamic>? driver; // For editing existing driver
  
  const AddDriverScreen({Key? key, this.driver}) : super(key: key);

  @override
  State<AddDriverScreen> createState() => _AddDriverScreenState();
}

class _AddDriverScreenState extends State<AddDriverScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _licenseController = TextEditingController();
  final _vehicleModelController = TextEditingController();
  final _vehiclePlateController = TextEditingController();
  final _emergencyContactController = TextEditingController();
  
  String _selectedVehicleType = 'Car';
  String _selectedStatus = 'Active';
  bool _isLoading = false;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _isEditing = widget.driver != null;
    
    if (_isEditing) {
      // Populate fields with existing driver data
      _nameController.text = widget.driver!['name'] ?? '';
      _emailController.text = widget.driver!['email'] ?? '';
      _phoneController.text = widget.driver!['phone'] ?? '';
      _addressController.text = widget.driver!['address'] ?? '';
      _licenseController.text = widget.driver!['licenseNumber'] ?? '';
      _vehicleModelController.text = widget.driver!['vehicleModel'] ?? '';
      _vehiclePlateController.text = widget.driver!['vehiclePlate'] ?? '';
      _emergencyContactController.text = widget.driver!['emergencyContact'] ?? '';
      _selectedVehicleType = widget.driver!['vehicleType'] ?? 'Car';
      _selectedStatus = widget.driver!['status'] ?? 'Active';
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _licenseController.dispose();
    _vehicleModelController.dispose();
    _vehiclePlateController.dispose();
    _emergencyContactController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.surfaceColor,
      appBar: PlatformAppBar(
        title: _isEditing ? 'Edit Driver' : 'Add New Driver',
        backgroundColor: Colors.white,
        foregroundColor: AppConstants.textColor,
        // actions: [
        //   PlatformButton(
        //     text: _isEditing ? 'Update' : 'Save',
        //     onPressed:  _saveDriver,
        //     isLoading: _isLoading,
        //   ),
        // ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Personal Information Section
            _buildSectionCard(
              title: 'Personal Information',
              children: [
                _buildTextField(
                  controller: _nameController,
                  label: 'Full Name',
                  icon: Icons.person,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter full name';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  controller: _emailController,
                  label: 'Email Address',
                  icon: Icons.email,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter email address';
                    }
                    if (!value.contains('@')) {
                      return 'Please enter a valid email';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  controller: _phoneController,
                  label: 'Phone Number',
                  icon: Icons.phone,
                  keyboardType: TextInputType.phone,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter phone number';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  controller: _addressController,
                  label: 'Address',
                  icon: Icons.location_on,
                  maxLines: 2,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter address';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  controller: _emergencyContactController,
                  label: 'Emergency Contact',
                  icon: Icons.emergency,
                  keyboardType: TextInputType.phone,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter emergency contact';
                    }
                    return null;
                  },
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.spacingSmall),
            
            // License Information Section
            _buildSectionCard(
              title: 'License Information',
              children: [
                _buildTextField(
                  controller: _licenseController,
                  label: 'License Number',
                  icon: Icons.credit_card,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter license number';
                    }
                    return null;
                  },
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.spacingSmall),
            
            // Vehicle Information Section
            _buildSectionCard(
              title: 'Vehicle Information',
              children: [
                _buildVehicleTypeDropdown(),
                const SizedBox(height: 16),
                _buildTextField(
                  controller: _vehicleModelController,
                  label: 'Vehicle Model',
                  icon: Icons.directions_car,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter vehicle model';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  controller: _vehiclePlateController,
                  label: 'License Plate',
                  icon: Icons.confirmation_number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter license plate';
                    }
                    return null;
                  },
                ),
              ],
            ),
            // const SizedBox(height: 10),
            
            // Status Section (only show when editing)
            // Status Section (only show when editing)
if (_isEditing) ...[ // Use a collection `if` with the spread operator
  const SizedBox(height: 20),
  _buildSectionCard(
    title: 'Status',
    children: [
      _buildStatusDropdown(),
    ],
  ),
],
            
            const SizedBox(height: AppDimensions.spacingMedium),
            
            // Save Button (bottom of form)
            PlatformButton(
              text: _isEditing ? 'Update Driver' : 'Add Driver',
              onPressed:  _saveDriver,
              isLoading: _isLoading,
              backgroundColor: AppConstants.primaryColor,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard({required String title, required List<Widget> children}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppConstants.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  _getSectionIcon(title),
                  color: AppConstants.primaryColor,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: AppTextStyles.heading3.copyWith(
                  fontWeight: FontWeight.w600,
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

  IconData _getSectionIcon(String title) {
    switch (title) {
      case 'Personal Information':
        return Icons.person;
      case 'License Information':
        return Icons.credit_card;
      case 'Vehicle Information':
        return Icons.directions_car;
      case 'Status':
        return Icons.info;
      default:
        return Icons.info;
    }
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      maxLines: maxLines,
      style: AppTextStyles.bodyText,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: AppTextStyles.bodyText.copyWith(
          color: Colors.grey[600],
        ),
        prefixIcon: Icon(
          icon,
          color: AppConstants.primaryColor,
          size: 20,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppConstants.primaryColor),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red),
        ),
        filled: true,
        fillColor: const Color(0xFFF8F9FA),
      ),
    );
  }

  Widget _buildVehicleTypeDropdown() {
    return DropdownButtonFormField<String>(
      value: _selectedVehicleType,
      decoration: InputDecoration(
        labelText: 'Vehicle Type',
        labelStyle: AppTextStyles.bodyText.copyWith(
          color: Colors.grey[600],
        ),
        prefixIcon: Icon(
          Icons.directions_car,
          color: AppConstants.primaryColor,
          size: 20,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppConstants.primaryColor),
        ),
        filled: true,
        fillColor: const Color(0xFFF8F9FA),
      ),
      items: ['Car', 'Motorcycle', 'Van', 'Truck'].map((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(
            value,
            style: AppTextStyles.bodyText,
          ),
        );
      }).toList(),
      onChanged: (String? newValue) {
        setState(() {
          _selectedVehicleType = newValue!;
        });
      },
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please select vehicle type';
        }
        return null;
      },
    );
  }

  Widget _buildStatusDropdown() {
    return DropdownButtonFormField<String>(
      value: _selectedStatus,
      decoration: InputDecoration(
        labelText: 'Status',
        labelStyle: AppTextStyles.bodyText.copyWith(
          color: Colors.grey[600],
        ),
        prefixIcon: Icon(
          Icons.info,
          color: AppConstants.primaryColor,
          size: 20,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppConstants.primaryColor),
        ),
        filled: true,
        fillColor: const Color(0xFFF8F9FA),
      ),
      items: ['Active', 'Inactive', 'On Delivery'].map((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(
            value,
            style: AppTextStyles.bodyText,
          ),
        );
      }).toList(),
      onChanged: (String? newValue) {
        setState(() {
          _selectedStatus = newValue!;
        });
      },
    );
  }

  void _saveDriver() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    // Call the async method
    _performSave();
  }

  Future<void> _performSave() async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));

    // Create driver data
    final driverData = {
      'id': _isEditing ? widget.driver!['id'] : DateTime.now().millisecondsSinceEpoch.toString(),
      'name': _nameController.text,
      'email': _emailController.text,
      'phone': _phoneController.text,
      'address': _addressController.text,
      'status': _selectedStatus,
      'vehicle': '${_vehicleModelController.text} - ${_vehiclePlateController.text}',
      'vehicleType': _selectedVehicleType,
      'vehicleModel': _vehicleModelController.text,
      'vehiclePlate': _vehiclePlateController.text,
      'licenseNumber': _licenseController.text,
      'emergencyContact': _emergencyContactController.text,
      'rating': _isEditing ? widget.driver!['rating'] : 0.0,
      'totalDeliveries': _isEditing ? widget.driver!['totalDeliveries'] : 0,
      'joinDate': _isEditing ? widget.driver!['joinDate'] : DateTime.now().toString().split(' ')[0],
      'lastDelivery': _isEditing ? widget.driver!['lastDelivery'] : 'Never',
    };

    setState(() {
      _isLoading = false;
    });

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white, size: 20),
            const SizedBox(width: 8),
            Text(_isEditing ? 'Driver updated successfully!' : 'Driver added successfully!'),
          ],
        ),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );

    // Return the driver data to the previous screen
    Navigator.pop(context, driverData);
  }
}
