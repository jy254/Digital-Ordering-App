import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';
import 'package:vag2_app/models/user.dart';

class AddUserScreen extends StatefulWidget {
  final Map<String, dynamic>? userToEdit;
  
  const AddUserScreen({super.key, this.userToEdit});

  @override
  State<AddUserScreen> createState() => _AddUserScreenState();
}

class _AddUserScreenState extends State<AddUserScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  
  String _selectedRole = 'Customer';
  String _selectedStatus = 'Active';
  bool _isLoading = false;
  bool _sendWelcomeEmail = true;
  bool _isEditMode = false;
  
  final List<String> _roles = ['Admin', 'Customer']; // Removed 'Manager'
  final List<String> _statuses = ['Active', 'Inactive'];

  @override
  void initState() {
    super.initState();
    _isEditMode = widget.userToEdit != null;
    
    if (_isEditMode) {
      // Pre-fill form with existing user data
      _nameController.text = widget.userToEdit!['name'] ?? '';
      _emailController.text = widget.userToEdit!['email'] ?? '';
      _phoneController.text = widget.userToEdit!['phone'] ?? '';
      _selectedRole = widget.userToEdit!['role'] ?? 'Customer';
      _selectedStatus = widget.userToEdit!['status'] ?? 'Active';
      _sendWelcomeEmail = false; // Don't send welcome email for edits
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:AppConstants.surfaceColor,
      appBar: PlatformAppBar(
        title: _isEditMode ? 'Edit User' : 'Add New User',
        backgroundColor: Colors.white,
        foregroundColor: AppConstants.textColor,
        // actions: [
        //   TextButton(
        //     onPressed: _isLoading ? null : _saveUser,
        //     child: Text(
        //       _isEditMode ? 'Update' : 'Save',
        //       style: AppTextStyles.bodyText.copyWith(
        //         color: AppConstants.primaryColor,
        //         fontWeight: FontWeight.w600,
        //       ),
        //     ),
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
              'Personal Information',
              Icons.person_outline,
              [
                _buildTextField(
                  controller: _nameController,
                  label: 'Full Name',
                  hint: 'Enter full name',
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
                  hint: 'Enter email address',
                  icon: Icons.email,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter email address';
                    }
                    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                      return 'Please enter a valid email address';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  controller: _phoneController,
                  label: 'Phone Number',
                  hint: 'Enter phone number',
                  icon: Icons.phone,
                  keyboardType: TextInputType.phone,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter phone number';
                    }
                    return null;
                  },
                ),
              ],
            ),
            const SizedBox(height: 20),
            
            // Account Settings Section
            _buildSectionCard(
              'Account Settings',
              Icons.settings_outlined,
              [
                // Role Selection
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'User Role',
                      style: AppTextStyles.bodyText.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                      color: const Color(0xFFF8F9FA),
                    borderRadius: BorderRadius.circular(12),
                                        border: Border.all(color: Colors.grey[200]!, width: 1),

                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: _selectedRole,
                          isExpanded: true,
                          items: _roles.map((role) {
                            return DropdownMenuItem(
                              value: role,
                              child: Row(
                                children: [
                                  Icon(
                                    _getRoleIcon(role),
                                    size: 20,
                                    color: _getRoleColor(role),
                                  ),
                                  const SizedBox(width: 12),
                                  Text(
                                    role,
                                    style: AppTextStyles.bodyText,
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              _selectedRole = value!;
                            });
                          },
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Status Selection (for edit mode)
                // if (_isEditMode) ...[
                //   Column(
                //     crossAxisAlignment: CrossAxisAlignment.start,
                //     children: [
                //       Text(
                //         'Status',
                //         style: AppTextStyles.bodyText.copyWith(
                //           fontWeight: FontWeight.w600,
                //         ),
                //       ),
                //       const SizedBox(height: 8),
                //       Container(
                //         padding: const EdgeInsets.symmetric(horizontal: 16),
                //         decoration: BoxDecoration(
                //           color: const Color(0xFFF2F2F7),
                //           borderRadius: BorderRadius.circular(12),
                //         ),
                //         child: DropdownButtonHideUnderline(
                //           child: DropdownButton<String>(
                //             value: _selectedStatus,
                //             isExpanded: true,
                //             items: _statuses.map((status) {
                //               return DropdownMenuItem(
                //                 value: status,
                //                 child: Row(
                //                   children: [
                //                     Icon(
                //                       status == 'Active' ? Icons.check_circle : Icons.cancel,
                //                       size: 20,
                //                       color: status == 'Active' ? Colors.green : Colors.red,
                //                     ),
                //                     const SizedBox(width: 12),
                //                     Text(
                //                       status,
                //                       style: AppTextStyles.bodyText,
                //                     ),
                //                   ],
                //                 ),
                //               );
                //             }).toList(),
                //             onChanged: (value) {
                //               setState(() {
                //                 _selectedStatus = value!;
                //               });
                //             },
                //           ),
                //         ),
                //       ),
                //     ],
                //   ),
                //   const SizedBox(height: 16),
                // ],
                // Only show password field for new users
                if (!_isEditMode) ...[
                  _buildTextField(
                    controller: _passwordController,
                    label: 'Temporary Password',
                    hint: 'Enter temporary password',
                    icon: Icons.lock,
                    obscureText: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter temporary password';
                      }
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                ],
                // Only show welcome email toggle for new users
                if (!_isEditMode)
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8F9FA),
                    borderRadius: BorderRadius.circular(12),
                                        border: Border.all(color: Colors.grey[200]!, width: 1),
 ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.email_outlined,
                          color: AppConstants.primaryColor,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Send Welcome Email',
                                style: AppTextStyles.bodyText.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                'Send login credentials via email',
                                style: AppTextStyles.bodyText.copyWith(
                                  color: Colors.grey[600],
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Switch(
                          value: _sendWelcomeEmail,
                          onChanged: (value) {
                            setState(() {
                              _sendWelcomeEmail = value;
                            });
                          },
                          activeColor: AppConstants.primaryColor,
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 32),
            
            // Create/Update User Button
            Container(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _saveUser,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppConstants.primaryColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
                child: _isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : Text(
                        _isEditMode ? 'Update User Account' : 'Create User Account',
                        style: AppTextStyles.bodyText.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard(String title, IconData icon, List<Widget> children) {
    return Container(
        padding : const EdgeInsets.all(20),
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
                    icon,
                    color: AppConstants.primaryColor,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: AppTextStyles.heading3.copyWith(
                    fontWeight: FontWeight.w600,
                    // fontSize: 16,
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
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    bool obscureText = false,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      validator: validator,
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

  IconData _getRoleIcon(String role) {
    switch (role) {
      case 'Admin':
        return Icons.admin_panel_settings;
      // case 'Driver':
      //   return Icons.local_shipping;
      case 'Customer':
        return Icons.person;
      default:
        return Icons.person;
    }
  }

  Color _getRoleColor(String role) {
    switch (role) {
      case 'Admin':
        return Colors.purple;
      case 'Driver':
        return Colors.orange;
      case 'Customer':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  void _saveUser() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      setState(() {
        _isLoading = false;
      });

      // Create updated user data
      Map<String, dynamic> userData = {
        'id': _isEditMode ? widget.userToEdit!['id'] : DateTime.now().millisecondsSinceEpoch.toString(),
        'name': _nameController.text,
        'email': _emailController.text,
        'phone': _phoneController.text,
        'role': _selectedRole,
        'status': _isEditMode ? _selectedStatus : 'Active',
        'joinDate': _isEditMode ? widget.userToEdit!['joinDate'] : DateTime.now().toString().split(' ')[0],
        'lastLogin': _isEditMode ? widget.userToEdit!['lastLogin'] : 'Never',
      };

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _isEditMode 
                ? 'User ${_nameController.text} updated successfully!' 
                : 'User ${_nameController.text} created successfully!'
          ),
          backgroundColor: AppConstants.successColor,
        ),
      );

      // Return the user data to the previous screen
      Navigator.pop(context, userData);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}