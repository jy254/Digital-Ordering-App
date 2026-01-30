import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';

class UserRolesScreen extends StatefulWidget {
  const UserRolesScreen({super.key});

  @override
  State<UserRolesScreen> createState() => _UserRolesScreenState();
}

class _UserRolesScreenState extends State<UserRolesScreen> {
  Map<String, Map<String, bool>> _rolePermissions = {};

  @override
  void initState() {
    super.initState();
    _initializeRolePermissions();
  }

  void _initializeRolePermissions() {
    _rolePermissions = {
      'Admin': {
        'View Users': true,
        'Add Users': true,
        'Edit Users': true,
        'Delete Users': true,
        'View Products': true,
        'Add Products': true,
        'Edit Products': true,
        'Delete Products': true,
        'View Orders': true,
        'Manage Orders': true,
        'View Reports': true,
        'System Settings': true,
        'Manage Drivers': true,
        'Assign Deliveries': true,
      },
      // Removed 'Manager' role entirely
      'Customer': {
        'View Users': false,
        'Add Users': false,
        'Edit Users': false,
        'Delete Users': false,
        'View Products': true,
        'Add Products': false,
        'Edit Products': false,
        'Delete Products': false,
        'View Orders': true,
        'Manage Orders': false,
        'View Reports': false,
        'System Settings': false,
        'Manage Drivers': false,
        'Assign Deliveries': false,
      },
      'Driver': {
        'View Users': false,
        'Add Users': false,
        'Edit Users': false,
        'Delete Users': false,
        'View Products': true,
        'Add Products': false,
        'Edit Products': false,
        'Delete Products': false,
        'View Orders': true,
        'Manage Orders': true,
        'View Reports': false,
        'System Settings': false,
        'Manage Drivers': false,
        'Assign Deliveries': false,
      },
    };
  }

  // NEW WIDGET FOR THE BANNER
  Widget _buildInfoBanner() {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppConstants.primaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppConstants.primaryColor.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(
            Icons.info_outline,
            color: AppConstants.primaryColor,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Tap a role to edit permissions.               Click ⋮ to rename/delete role',
              style: AppTextStyles.bodyText.copyWith(
                color: AppConstants.primaryColor,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.surfaceColor,
      appBar: PlatformAppBar(
        title: 'User Roles & Permissions',
        backgroundColor: Colors.white,
        foregroundColor: AppConstants.textColor,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _showAddRoleDialog,
          ),
        ],
      ),
      // MODIFIED BODY TO INCLUDE BANNER
      body: Column(
        children: [
          _buildInfoBanner(), // Banner is added here
          Expanded( // ListView is wrapped in Expanded
            child: ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: _rolePermissions.keys.length,
              itemBuilder: (context, index) {
                final role = _rolePermissions.keys.elementAt(index);
                return _buildRoleCard(role);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRoleCard(String role) {
    final permissions = _rolePermissions[role]!;
    final enabledCount = permissions.values.where((enabled) => enabled).length;

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        // boxShadow: [
        //   BoxShadow(
        //     color: Colors.black.withOpacity(0.05),
        //     blurRadius: 10,
        //     offset: const Offset(0, 2),
        //   ),
        // ],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: Colors.transparent, // This removes the divider lines
        ),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.all(20),
          childrenPadding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: _getRoleColor(role).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              _getRoleIcon(role),
              color: _getRoleColor(role),
              size: 24,
            ),
          ),
          title: Text(
            role,
            style: AppTextStyles.bodyText.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: 18,
            ),
          ),
          subtitle: Text(
            '$enabledCount of ${permissions.length} permissions enabled',
            style: AppTextStyles.bodyText.copyWith(
              color: Colors.grey[600],
              fontSize: 14,
            ),
          ),
          trailing: PopupMenuButton(
            icon: const Icon(Icons.more_vert),
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'edit',
                child: Row(
                  children: [
                    Icon(Icons.edit, size: 18),
                    SizedBox(width: 8),
                    Text('Rename'),
                  ],
                ),
              ),
              if (role != 'Admin') // Don't allow deleting Admin role
                const PopupMenuItem(
                  value: 'delete',
                  child: Row(
                    children: [
                      Icon(Icons.delete, size: 18, color: Colors.red),
                      SizedBox(width: 8),
                      Text('Delete Role', style: TextStyle(color: Colors.red)),
                    ],
                  ),
                ),
            ],
            onSelected: (value) {
              if (value == 'edit') {
                _editRole(role);
              } else if (value == 'delete') {
                _deleteRole(role);
              }
            },
          ),
          children: [
            Column(
              children: permissions.entries.map((entry) {
                return _buildPermissionTile(
                  role,
                  entry.key,
                  entry.value,
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => _saveRolePermissions(role),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppConstants.primaryColor,
                      side: BorderSide(color: AppConstants.primaryColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Save'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => _resetRolePermissions(role),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.grey[700],
                      side: BorderSide(color: Colors.grey[400]!),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Reset'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPermissionTile(String role, String permission, bool enabled) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color:AppConstants.surfaceColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            _getPermissionIcon(permission),
            size: 20,
            color: enabled ? AppConstants.primaryColor : Colors.grey[500],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              permission,
              style: AppTextStyles.bodyText.copyWith(
                color: enabled ? AppConstants.textColor : Colors.grey[600],
                fontWeight: enabled ? FontWeight.w500 : FontWeight.normal,
              ),
            ),
          ),
          Switch(
            value: enabled,
            onChanged: role == 'Admin' && _isAdminCriticalPermission(permission)
                ? null // Don't allow disabling critical admin permissions
                : (value) {
                    setState(() {
                      _rolePermissions[role]![permission] = value;
                    });
                  },
            activeColor: AppConstants.primaryColor,
          ),
        ],
      ),
    );
  }

  bool _isAdminCriticalPermission(String permission) {
    return ['System Settings', 'Delete Users', 'View Reports'].contains(permission);
  }

  IconData _getPermissionIcon(String permission) {
    switch (permission) {
      case 'View Users':
      case 'Add Users':
      case 'Edit Users':
      case 'Delete Users':
        return Icons.people;
      case 'View Products':
      case 'Add Products':
      case 'Edit Products':
      case 'Delete Products':
        return Icons.inventory;
      case 'View Orders':
      case 'Manage Orders':
        return Icons.shopping_cart;
      case 'View Reports':
        return Icons.analytics;
      case 'System Settings':
        return Icons.settings;
      case 'Manage Drivers':
      case 'Assign Deliveries':
        return Icons.local_shipping;
      default:
        return Icons.security;
    }
  }

  IconData _getRoleIcon(String role) {
    switch (role) {
      case 'Admin':
        return Icons.admin_panel_settings;
      case 'Driver':
        return Icons.local_shipping;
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

  void _showAddRoleDialog() {
    final TextEditingController roleNameController = TextEditingController();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add New Role'),
        content: TextField(
          controller: roleNameController,
          decoration: const InputDecoration(
            labelText: 'Role Name',
            hintText: 'Enter role name',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (roleNameController.text.isNotEmpty) {
                setState(() {
                  _rolePermissions[roleNameController.text] = {
                    'View Users': false,
                    'Add Users': false,
                    'Edit Users': false,
                    'Delete Users': false,
                    'View Products': true,
                    'Add Products': false,
                    'Edit Products': false,
                    'Delete Products': false,
                    'View Orders': false,
                    'Manage Orders': false,
                    'View Reports': false,
                    'System Settings': false,
                    'Manage Drivers': false,
                    'Assign Deliveries': false,
                  };
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Role "${roleNameController.text}" created')),
                );
              }
            },
            child: const Text('Create'),
          ),
        ],
      ),
    );
  }

  void _editRole(String role) {
    final TextEditingController roleNameController = TextEditingController(text: role);
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Rename Role'),
        content: TextField(
          controller: roleNameController,
          decoration: const InputDecoration(
            labelText: 'Role Name',
            hintText: 'Enter new role name',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (roleNameController.text.isNotEmpty && roleNameController.text != role) {
                setState(() {
                  final permissions = _rolePermissions[role]!;
                  _rolePermissions.remove(role);
                  _rolePermissions[roleNameController.text] = permissions;
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Role renamed from "$role" to "${roleNameController.text}"'),
                    backgroundColor: Colors.green,
                  ),
                );
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _deleteRole(String role) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Role'),
        content: Text('Are you sure you want to delete the "$role" role?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _rolePermissions.remove(role);
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Role "$role" deleted')),
              );
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _saveRolePermissions(String role) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Permissions for "$role" saved successfully!'),
        backgroundColor: AppConstants.successColor,
      ),
    );
  }

  void _resetRolePermissions(String role) {
    setState(() {
      _initializeRolePermissions();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Permissions for "$role" reset to default')),
    );
  }
}