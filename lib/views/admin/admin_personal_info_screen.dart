import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';

class AdminPersonalInfoScreen extends StatefulWidget {
  const AdminPersonalInfoScreen({Key? key}) : super(key: key);

  @override
  State<AdminPersonalInfoScreen> createState() => _AdminPersonalInfoScreenState();
}

class _AdminPersonalInfoScreenState extends State<AdminPersonalInfoScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _isEditing = false;
  
  // Admin data controllers with sample data
  final TextEditingController _firstNameController = TextEditingController(text: 'Admin');
  final TextEditingController _lastNameController = TextEditingController(text: 'User');
  final TextEditingController _emailController = TextEditingController(text: 'admin@vagapp.com');
  final TextEditingController _phoneController = TextEditingController(text: '+60 12-345-6789');
  final TextEditingController _positionController = TextEditingController(text: 'System Administrator');
  final TextEditingController _departmentController = TextEditingController(text: 'IT Department');
  final TextEditingController _employeeIdController = TextEditingController(text: 'ADM001');
  final TextEditingController _addressController = TextEditingController(text: '123 Admin Street, Kuala Lumpur, Malaysia');
  final TextEditingController _emergencyContactController = TextEditingController(text: '+60 12-999-8888');
  final TextEditingController _emergencyNameController = TextEditingController(text: 'Emergency Contact');

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _positionController.dispose();
    _departmentController.dispose();
    _employeeIdController.dispose();
    _addressController.dispose();
    _emergencyContactController.dispose();
    _emergencyNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.surfaceColor,
      appBar: PlatformAppBar(
        title: 'Personal Information',
        backgroundColor: AppConstants.backgroundColor,
        foregroundColor: AppConstants.textColor,
        actions: [
          IconButton(
            icon: Icon(_isEditing ? Icons.save : Icons.edit),
            onPressed: () {
              if (_isEditing) {
                _saveChanges();
              } else {
                setState(() => _isEditing = true);
              }
            },
          ),
          if (_isEditing)
            IconButton(
              icon: const Icon(Icons.cancel),
              onPressed: () => setState(() => _isEditing = false),
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppDimensions.spacingSmall),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildProfileHeader(),
              const SizedBox(height: AppDimensions.spacingSmall),
              _buildSection('Personal Information', [
                _buildTextField('First Name', _firstNameController, Icons.person),
                _buildTextField('Last Name', _lastNameController, Icons.person_outline),
                _buildTextField('Email', _emailController, Icons.email, keyboardType: TextInputType.emailAddress),
                _buildTextField('Phone', _phoneController, Icons.phone, keyboardType: TextInputType.phone),
              ]),
              const SizedBox(height: AppDimensions.spacingSmall),
              _buildSection('Work Information', [
                _buildTextField('Position', _positionController, Icons.work),
                _buildTextField('Department', _departmentController, Icons.business),
                _buildTextField('Employee ID', _employeeIdController, Icons.badge),
                _buildTextField('Address', _addressController, Icons.location_on, maxLines: 3),
              ]),
              const SizedBox(height: AppDimensions.spacingSmall),
              _buildSection('Emergency Contact', [
                _buildTextField('Emergency Contact Name', _emergencyNameController, Icons.contact_emergency),
                _buildTextField('Emergency Phone', _emergencyContactController, Icons.emergency, keyboardType: TextInputType.phone),
              ]),
              const SizedBox(height: 32),
              if (_isEditing) _buildActionButtons(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24), // Adjusted padding
    width: double.infinity, // Ensure it takes the full width
    decoration: BoxDecoration(
      color: AppConstants.backgroundColor,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 10,
          offset: const Offset(0, 2),
        ),
      ],
    ),
    // The main child is a Column to stack text vertically
    child: Column(
      // Horizontally center all children within the Column
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Name Text
        Text(
          '${_firstNameController.text} ${_lastNameController.text}',
          style: AppTextStyles.heading2.copyWith(
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 2),

        // Position Text
        Text(
          _positionController.text,
          style: AppTextStyles.bodyText.copyWith(
            color: AppConstants.lightTextColor,
            fontSize: 14,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),

        // Administrator Role Badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(
            color: AppConstants.primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            'Administrator',
            style: AppTextStyles.labelText.copyWith(
              color: AppConstants.primaryColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    ),
  );
}

  Widget _buildSection(String title, List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: AppConstants.backgroundColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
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
              style: AppTextStyles.subheading.copyWith(
                fontWeight: FontWeight.w600,
                color: AppConstants.primaryColor,
              ),
            ),
          ),
          ...children,
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller,
    IconData icon, {
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.spacingMedium,
        vertical: AppDimensions.spacingSmall,
      ),
      child: TextFormField(
        controller: controller,
        enabled: _isEditing,
        keyboardType: keyboardType,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: AppConstants.primaryColor),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: AppConstants.primaryColor),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter $label';
          }
          return null;
        },
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: () => setState(() => _isEditing = false),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey.shade300,
              foregroundColor: Colors.black87,
              padding: EdgeInsets.symmetric(vertical: AppDimensions.spacingMedium),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Cancel'),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: ElevatedButton(
            onPressed: _saveChanges,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppConstants.primaryColor,
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(vertical: AppDimensions.spacingMedium),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Save Changes'),
          ),
        ),
      ],
    );
  }

  void _saveChanges() {
    if (_formKey.currentState!.validate()) {
      setState(() => _isEditing = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Personal information updated successfully!'),
          backgroundColor: AppConstants.successColor,
        ),
      );
    }
  }
}