import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';
import 'package:vag2_app/views/admin/add_user_screen.dart';


class ViewUsersScreen extends StatefulWidget {
  const ViewUsersScreen({super.key});

  @override
  State<ViewUsersScreen> createState() => _ViewUsersScreenState();
}

class _ViewUsersScreenState extends State<ViewUsersScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedRole = 'All';
  final List<String> _roles = ['All', 'Admin', 'Customer', 'Driver'];
  
  // Make users list editable and add phone field to initial data
  List<Map<String, dynamic>> _users = [];
  
  @override
  void initState() {
    super.initState();
    _users = _getAllUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.surfaceColor, // iOS background
      appBar: PlatformAppBar(
        title: 'All Users',
        backgroundColor: Colors.white,
        foregroundColor: AppConstants.textColor,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _navigateToAddUser(),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search and Filter Section - Updated Design
          Container(
               padding: const EdgeInsets.all(AppDimensions.spacingSmall),
            color: AppConstants.backgroundColor,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Search Bar
                Container(
                  decoration: BoxDecoration(
                   color: const Color(0xFFF8F9FA),
                    borderRadius: BorderRadius.circular(12),
                                        border: Border.all(color: Colors.grey[200]!, width: 1),

                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (value) => setState(() => _searchQuery = value),
                    style: AppTextStyles.bodyText,
                    decoration: InputDecoration(
                      hintText: 'Search users...',
                      hintStyle: AppTextStyles.bodyText.copyWith(
                        color: AppConstants.lightTextColor,
                      ),
                      prefixIcon: const Icon(
                        Icons.search_rounded,
                        color: AppConstants.lightTextColor,
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: AppDimensions.spacingMedium,
                        vertical: 12,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                
                // Role Filter Label
                Padding(
                  padding: const EdgeInsets.only(left: 4.0, bottom: 4.0),
                  child: Text(
                    'Role',
                    style: AppTextStyles.bodyTextLink.copyWith(
                      color: Colors.grey,
                      fontSize: 10,
                    ),
                  ),
                ),
                
                // Role Filter Pills
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _roles.map((role) => _buildFilterPill(role)).toList(),
                  ),
                ),
              ],
            ),
          ),
          // Users List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: _getFilteredUsers().length,
              itemBuilder: (context, index) {
                final user = _getFilteredUsers()[index];
                return _buildUserCard(user);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterPill(String filter) {
    final isSelected = _selectedRole == filter;
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: () => setState(() => _selectedRole = filter),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.spacingMedium,
            vertical: 8,
          ),
          decoration: BoxDecoration(
            color: isSelected
                ? AppConstants.primaryColor
                : Colors.grey[100],
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isSelected
                  ? AppConstants.primaryColor
                  : Colors.grey[300]!,
              width: 1,
            ),
          ),
          child: Text(
            filter,
            style: AppTextStyles.bodyText.copyWith(
              color: isSelected
                  ? Colors.white
                  : AppConstants.textColor,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildUserCard(Map<String, dynamic> user) {
    return Container(
      margin: const EdgeInsets.only(right: 10, left: 10, bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.only(right:10,left: 16,top: 8,bottom: 8),
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppConstants.primaryColor.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
            user['name'].toString().substring(0, 1).toUpperCase(),
            style: AppTextStyles.bodyText.copyWith(
              color: AppConstants.primaryColor,
              fontWeight: FontWeight.bold,
                fontSize: 18,
            ),
            ),
          ),
        ),
        title: Text(
          user['name'],
          style: AppTextStyles.bodyText.copyWith(
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // const SizedBox(height: 4),
            Text(
              user['email'],
              style: AppTextStyles.bodyText.copyWith(
                color: Colors.grey[600],
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: _getRoleColor(user['role']).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    user['role'],
                    style: AppTextStyles.bodyText.copyWith(
                      color: _getRoleColor(user['role']),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: user['status'] == 'Active' ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    user['status'],
                    style: AppTextStyles.bodyText.copyWith(
                      color: user['status'] == 'Active' ? Colors.green : Colors.red,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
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
                  Text('Edit'),
                ],
              ),
            ),
            const PopupMenuItem(
              value: 'delete',
              child: Row(
                children: [
                  Icon(Icons.delete, size: 18, color: Colors.red),
                  SizedBox(width: 8),
                  Text('Delete', style: TextStyle(color: Colors.red)),
                ],
              ),
            ),
          ],
          onSelected: (value) {
            if (value == 'edit') {
              _editUser(user);
            } else if (value == 'delete') {
              _deleteUser(user);
            }
          },
        ),
        onTap: () => _viewUserDetails(user),
      ),
    );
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

  void _editUser(Map<String, dynamic> user) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddUserScreen(userToEdit: user),
      ),
    ).then((result) {
      // Update the user in the list if data was returned
      if (result != null && result is Map<String, dynamic>) {
        setState(() {
          final userIndex = _users.indexWhere((u) => u['id'] == result['id']);
          if (userIndex != -1) {
            _users[userIndex] = result;
          }
        });
      }
    });
  }

  void _navigateToAddUser() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AddUserScreen(),
      ),
    ).then((result) {
      // Add new user to the list if data was returned
      if (result != null && result is Map<String, dynamic>) {
        setState(() {
          _users.add(result);
        });
      }
    });
  }

  void _deleteUser(Map<String, dynamic> user) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete User'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.warning_amber_rounded,
              color: Colors.orange,
              size: 48,
            ),
            const SizedBox(height: 16),
            Text(
              'Are you sure you want to delete ${user['name']}?',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),
            const Text(
              'This action cannot be undone.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _users.removeWhere((u) => u['id'] == user['id']);
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${user['name']} deleted successfully'),
                  backgroundColor: Colors.red,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  List<Map<String, dynamic>> _getAllUsers() {
    return [
      {
        'id': '1',
        'name': 'John Doe',
        'email': 'john.doe@example.com',
        'phone': '+60123456789',
        'role': 'Admin',
        'status': 'Active',
        'joinDate': '2024-01-15',
        'lastLogin': '2024-03-15 10:30 AM',
      },
      {
        'id': '2',
        'name': 'Jane Smith',
        'email': 'jane.smith@example.com',
        'phone': '+60198765432',
        'role': 'Customer',
        'status': 'Active',
        'joinDate': '2024-02-20',
        'lastLogin': '2024-03-14 2:15 PM',
      },
      {
        'id': '3',
        'name': 'Mike Johnson',
        'email': 'mike.johnson@example.com',
        'phone': '+60187654321',
        'role': 'Driver',
        'status': 'Active',
        'joinDate': '2024-01-10',
        'lastLogin': '2024-03-15 8:45 AM',
      },
      // Removed the Manager user (Sarah Wilson)
    ];
  }

  List<Map<String, dynamic>> _getFilteredUsers() {
    List<Map<String, dynamic>> filteredUsers = _users;
    
    // Filter by search query
    if (_searchQuery.isNotEmpty) {
      filteredUsers = filteredUsers.where((user) {
        return user['name'].toString().toLowerCase().contains(_searchQuery.toLowerCase()) ||
               user['email'].toString().toLowerCase().contains(_searchQuery.toLowerCase()) ||
               user['role'].toString().toLowerCase().contains(_searchQuery.toLowerCase());
      }).toList();
    }
    
    // Filter by role
    if (_selectedRole != 'All') {
      filteredUsers = filteredUsers.where((user) {
        return user['role'] == _selectedRole;
      }).toList();
    }
    
    return filteredUsers;
  }

  void _viewUserDetails(Map<String, dynamic> user) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.6,
          minChildSize: 0.4,
          maxChildSize: 0.9,
          builder: (context, scrollController) {
            return Container(
              padding: const EdgeInsets.all(AppDimensions.spacingLarge),
              child: ListView(
                controller: scrollController,
                children: [
                  // Title and Role Badge
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(user['name'], style: AppTextStyles.subheading),
                      _buildRoleBadge(user['role']),
                    ],
                  ),
                  Divider(
                    color: Colors.grey,
                    thickness: 0.5,
                    height: 20.0,
                    indent: 1.0,
                    endIndent: 1.0,
                  ),
                  const SizedBox(height: 10),
 
                  // Contact Information Section
                  _buildDetailSection("Contact Information", children: [
                    _buildDetailTableRow('Email', user['email']),
                    _buildDetailTableRow('Phone', user['phone']),
                  ]),
                  const SizedBox(height: 10),

                  Divider(
                    color: Colors.grey,
                    thickness: 0.5,
                    height: 20.0,
                    indent: 1.0,
                    endIndent: 1.0,
                  ),
                  const SizedBox(height: 10),
                  
                  // Account Information Section
                  _buildDetailSection("Account Information", children: [
                    _buildDetailTableRow('Role', user['role']),
                    _buildDetailTableRow('Join Date', user['joinDate']),
                    _buildDetailTableRow('Last Login', user['lastLogin']),
                  ]),
                  const SizedBox(height: 16),
                  
                  // Action Buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: AppConstants.primaryColor),
                          ),
                          child: const Text('Close'),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                            _editUser(user);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppConstants.primaryColor,
                            foregroundColor: Colors.white,
                          ),
                          child: const Text('Edit User'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // Helper method for creating section titles in the details sheet
  Widget _buildDetailSection(String title, {required List<TableRow> children}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.bodyText.copyWith(
            fontWeight: FontWeight.bold,
            color: AppConstants.textColor,
          ),
        ),
        const SizedBox(height: 8),
        Table(
          columnWidths: const {
            0: IntrinsicColumnWidth(), // Width based on label content
            1: FlexColumnWidth(),      // Width takes remaining space
          },
          children: children,
        ),
      ],
    );
  }

  // Helper method for creating each row in the details table for perfect alignment
  TableRow _buildDetailTableRow(String label, String value) {
    return TableRow(
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 8.0, right: 16.0),
          child: Text(
            label,
            style: AppTextStyles.bodyText.copyWith(color: AppConstants.lightTextColor),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Text(
            value,
            style: AppTextStyles.bodyText.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }

  // Helper method for creating role badges
  Widget _buildRoleBadge(String role) {
    Color color;
    switch (role) {
      case 'Admin':
        color = Colors.red;
        break;
      case 'Driver':
        color = Colors.blue;
        break;
      case 'Customer':
        color = Colors.green;
        break;
      default:
        color = Colors.grey;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        role,
        style: AppTextStyles.bodyText.copyWith(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}