// import 'package:flutter/material.dart';
// import 'package:vag2_app/core/constants.dart';
// import 'package:vag2_app/core/text_styles.dart';
// import 'package:vag2_app/core/responsive_helper.dart';
// import 'package:vag2_app/core/dimensions.dart';
// import 'package:vag2_app/widgets/platform_aware_widget.dart';

// class UserManagementScreen extends StatefulWidget {
//   const UserManagementScreen({super.key});

//   @override
//   State<UserManagementScreen> createState() => _UserManagementScreenState();
// }

// class _UserManagementScreenState extends State<UserManagementScreen> {
//   final TextEditingController _searchController = TextEditingController();
//   String _searchQuery = '';
//   String _selectedFilter = 'All';
  
//   final List<Map<String, dynamic>> _users = [
//     {
//       'id': '1',
//       'name': 'John Doe',
//       'email': 'john@example.com',
//       'role': 'Customer',
//       'status': 'Active',
//       'joinDate': '2024-01-15',
//       'avatar': Icons.person,
//       'orders': 12,
//       'phone': '+60123456789'
//     },
//     {
//       'id': '2',
//       'name': 'Jane Smith',
//       'email': 'jane@example.com',
//       'role': 'Driver',
//       'status': 'Active',
//       'joinDate': '2024-02-20',
//       'avatar': Icons.local_shipping,
//       'orders': 45,
//       'phone': '+60198765432'
//     },
//     {
//       'id': '3',
//       'name': 'Mike Johnson',
//       'email': 'mike@example.com',
//       'role': 'Admin',
//       'status': 'Active',
//       'joinDate': '2024-01-10',
//       'avatar': Icons.admin_panel_settings,
//       'orders': 0,
//       'phone': '+60187654321'
//     },
//   ];

//   List<Map<String, dynamic>> get _filteredUsers {
//     return _users.where((user) {
//       final matchesSearch = user['name'].toLowerCase().contains(_searchQuery.toLowerCase()) ||
//                            user['email'].toLowerCase().contains(_searchQuery.toLowerCase());
//       final matchesFilter = _selectedFilter == 'All' || user['role'] == _selectedFilter;
//       return matchesSearch && matchesFilter;
//     }).toList();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF2F2F7),
//       appBar: AppBar(
//         title: const Text(
//           'User Management',
//           style: TextStyle(
//             color: Colors.black,
//             fontWeight: FontWeight.w600,
//             fontSize: 18,
//           ),
//         ),
//         backgroundColor: Colors.white,
//         elevation: 0,
//         centerTitle: true,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
//           onPressed: () => Navigator.pop(context),
//         ),
//       ),
//       body: Column(
//         children: [
//           // Search and Filter Section
//           Container(
//             color: Colors.white,
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               children: [
//                 // Search Bar
//                 Container(
//                   decoration: BoxDecoration(
//                     color: const Color(0xFFF2F2F7),
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: TextField(
//                     controller: _searchController,
//                     onChanged: (value) => setState(() => _searchQuery = value),
//                     decoration: InputDecoration(
//                       hintText: 'Search users...',
//                       hintStyle: TextStyle(color: Colors.grey[500]),
//                       prefixIcon: Icon(Icons.search, color: Colors.grey[500], size: 20),
//                       border: InputBorder.none,
//                       contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 12),
//                 // Filter Chips
//                 SingleChildScrollView(
//                   scrollDirection: Axis.horizontal,
//                   child: Row(
//                     children: ['All', 'Customer', 'Driver', 'Admin'].map((filter) {
//                       final isSelected = _selectedFilter == filter;
//                       return Padding(
//                         padding: const EdgeInsets.only(right: 8),
//                         child: GestureDetector(
//                           onTap: () => setState(() => _selectedFilter = filter),
//                           child: Container(
//                             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                             decoration: BoxDecoration(
//                               color: isSelected ? AppConstants.primaryColor : Colors.grey[200],
//                               borderRadius: BorderRadius.circular(20),
//                             ),
//                             child: Text(
//                               filter,
//                               style: TextStyle(
//                                 color: isSelected ? Colors.white : Colors.grey[700],
//                                 fontWeight: FontWeight.w500,
//                                 fontSize: 14,
//                               ),
//                             ),
//                           ),
//                         ),
//                       );
//                     }).toList(),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           // Users List
//           Expanded(
//             child: ListView.builder(
//               padding: const EdgeInsets.all(16),
//               itemCount: _filteredUsers.length,
//               itemBuilder: (context, index) {
//                 final user = _filteredUsers[index];
//                 return _buildUserCard(user, index);
//               },
//             ),
//           ),
//         ],
//       ),
//       floatingActionButton: Container(
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(16),
//           boxShadow: [
//             BoxShadow(
//               color: AppConstants.primaryColor.withOpacity(0.3),
//               blurRadius: 10,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: FloatingActionButton(
//           onPressed: () => _showAddUserDialog(),
//           backgroundColor: AppConstants.primaryColor,
//           elevation: 0,
//           child: const Icon(Icons.add, color: Colors.white, size: 24),
//         ),
//       ),
//     );
//   }

//   Widget _buildUserCard(Map<String, dynamic> user, int index) {
//     final statusColor = user['status'] == 'Active' 
//         ? Colors.green 
//         : Colors.red;
    
//     return Container(
//       margin: const EdgeInsets.only(bottom: 12),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 10,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Material(
//         color: Colors.transparent,
//         child: InkWell(
//           borderRadius: BorderRadius.circular(12),
//           onTap: () => _showUserDetails(user),
//           child: Padding(
//             padding: const EdgeInsets.all(16),
//             child: Row(
//               children: [
//                 // Avatar
//                 Container(
//                   width: 50,
//                   height: 50,
//                   decoration: BoxDecoration(
//                     color: AppConstants.primaryColor.withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Icon(
//                     user['avatar'],
//                     color: AppConstants.primaryColor,
//                     size: 24,
//                   ),
//                 ),
//                 const SizedBox(width: 16),
//                 // User Info
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         user['name'],
//                         style: const TextStyle(
//                           fontWeight: FontWeight.w600,
//                           fontSize: 16,
//                           color: Colors.black,
//                         ),
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         user['email'],
//                         style: TextStyle(
//                           color: Colors.grey[600],
//                           fontSize: 14,
//                         ),
//                       ),
//                       const SizedBox(height: 8),
//                       Row(
//                         children: [
//                           Container(
//                             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                             decoration: BoxDecoration(
//                               color: statusColor.withOpacity(0.1),
//                               borderRadius: BorderRadius.circular(6),
//                             ),
//                             child: Text(
//                               user['role'],
//                               style: TextStyle(
//                                 color: statusColor,
//                                 fontSize: 12,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                           ),
//                           const SizedBox(width: 8),
//                           Text(
//                             '${user['orders']} orders',
//                             style: TextStyle(
//                               color: Colors.grey[500],
//                               fontSize: 12,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//                 // Actions
//                 PopupMenuButton(
//                   icon: Icon(
//                     Icons.more_horiz,
//                     color: Colors.grey[400],
//                   ),
//                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//                   itemBuilder: (context) => [
//                     PopupMenuItem(
//                       value: 'edit',
//                       child: Row(
//                         children: [
//                           Icon(Icons.edit, size: 18, color: AppConstants.primaryColor),
//                           const SizedBox(width: 8),
//                           const Text('Edit'),
//                         ],
//                       ),
//                     ),
//                     PopupMenuItem(
//                       value: 'delete',
//                       child: Row(
//                         children: [
//                           const Icon(Icons.delete, size: 18, color: Colors.red),
//                           const SizedBox(width: 8),
//                           const Text('Delete'),
//                         ],
//                       ),
//                     ),
//                   ],
//                   onSelected: (value) {
//                     if (value == 'edit') {
//                       _showEditUserDialog(user);
//                     } else if (value == 'delete') {
//                       _showDeleteConfirmation(user);
//                     }
//                   },
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   void _showUserDetails(Map<String, dynamic> user) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//         title: const Text(
//           'User Details',
//           style: TextStyle(fontWeight: FontWeight.w600),
//         ),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _buildDetailRow('Name', user['name']),
//             _buildDetailRow('Email', user['email']),
//             _buildDetailRow('Phone', user['phone']),
//             _buildDetailRow('Role', user['role']),
//             _buildDetailRow('Status', user['status']),
//             _buildDetailRow('Join Date', user['joinDate']),
//             _buildDetailRow('Total Orders', user['orders'].toString()),
//           ],
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: Text(
//               'Close',
//               style: TextStyle(color: AppConstants.primaryColor),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildDetailRow(String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           SizedBox(
//             width: 80,
//             child: Text(
//               '$label:',
//               style: TextStyle(
//                 fontWeight: FontWeight.w500,
//                 color: Colors.grey[600],
//               ),
//             ),
//           ),
//           Expanded(
//             child: Text(
//               value,
//               style: const TextStyle(
//                 fontWeight: FontWeight.w500,
//                 color: Colors.black,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   void _showAddUserDialog() {
//     final nameController = TextEditingController();
//     final emailController = TextEditingController();
//     final phoneController = TextEditingController();
//     String selectedRole = 'Customer';
    
//     showDialog(
//       context: context,
//       builder: (context) => StatefulBuilder(
//         builder: (context, setState) => AlertDialog(
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//           title: const Text(
//             'Add New User',
//             style: TextStyle(fontWeight: FontWeight.w600),
//           ),
//           content: SingleChildScrollView(
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 _buildTextField(nameController, 'Full Name', Icons.person_outline),
//                 const SizedBox(height: 16),
//                 _buildTextField(emailController, 'Email', Icons.email_outlined),
//                 const SizedBox(height: 16),
//                 _buildTextField(phoneController, 'Phone Number', Icons.phone_outlined),
//                 const SizedBox(height: 16),
//                 Container(
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.grey[300]!),
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: DropdownButtonFormField<String>(
//                     value: selectedRole,
//                     decoration: const InputDecoration(
//                       labelText: 'Role',
//                       prefixIcon: Icon(Icons.work_outline),
//                       border: InputBorder.none,
//                       contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//                     ),
//                     items: ['Customer', 'Driver', 'Admin'].map((role) {
//                       return DropdownMenuItem(value: role, child: Text(role));
//                     }).toList(),
//                     onChanged: (value) => setState(() => selectedRole = value!),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: Text(
//                 'Cancel',
//                 style: TextStyle(color: Colors.grey[600]),
//               ),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 if (nameController.text.isNotEmpty && emailController.text.isNotEmpty) {
//                   setState(() {
//                     _users.add({
//                       'id': DateTime.now().millisecondsSinceEpoch.toString(),
//                       'name': nameController.text,
//                       'email': emailController.text,
//                       'phone': phoneController.text,
//                       'role': selectedRole,
//                       'status': 'Active',
//                       'joinDate': DateTime.now().toString().split(' ')[0],
//                       'avatar': selectedRole == 'Driver' ? Icons.local_shipping : 
//                                selectedRole == 'Admin' ? Icons.admin_panel_settings : Icons.person,
//                       'orders': 0,
//                     });
//                   });
//                   Navigator.pop(context);
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     SnackBar(
//                       content: const Text('User added successfully!'),
//                       backgroundColor: Colors.green,
//                       behavior: SnackBarBehavior.floating,
//                       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//                     ),
//                   );
//                 }
//               },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: AppConstants.primaryColor,
//                 foregroundColor: Colors.white,
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//               ),
//               child: const Text('Add User'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildTextField(TextEditingController controller, String label, IconData icon) {
//     return Container(
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.grey[300]!),
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: TextField(
//         controller: controller,
//         decoration: InputDecoration(
//           labelText: label,
//           prefixIcon: Icon(icon),
//           border: InputBorder.none,
//           contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//         ),
//       ),
//     );
//   }

//   void _showEditUserDialog(Map<String, dynamic> user) {
//     final nameController = TextEditingController(text: user['name']);
//     final emailController = TextEditingController(text: user['email']);
//     final phoneController = TextEditingController(text: user['phone']);
//     String selectedRole = user['role'];
    
//     showDialog(
//       context: context,
//       builder: (context) => StatefulBuilder(
//         builder: (context, setState) => AlertDialog(
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//           title: const Text(
//             'Edit User',
//             style: TextStyle(fontWeight: FontWeight.w600),
//           ),
//           content: SingleChildScrollView(
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 _buildTextField(nameController, 'Full Name', Icons.person_outline),
//                 const SizedBox(height: 16),
//                 _buildTextField(emailController, 'Email', Icons.email_outlined),
//                 const SizedBox(height: 16),
//                 _buildTextField(phoneController, 'Phone Number', Icons.phone_outlined),
//                 const SizedBox(height: 16),
//                 Container(
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.grey[300]!),
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: DropdownButtonFormField<String>(
//                     value: selectedRole,
//                     decoration: const InputDecoration(
//                       labelText: 'Role',
//                       prefixIcon: Icon(Icons.work_outline),
//                       border: InputBorder.none,
//                       contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//                     ),
//                     items: ['Customer', 'Driver', 'Admin'].map((role) {
//                       return DropdownMenuItem(value: role, child: Text(role));
//                     }).toList(),
//                     onChanged: (value) => setState(() => selectedRole = value!),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: Text(
//                 'Cancel',
//                 style: TextStyle(color: Colors.grey[600]),
//               ),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 final userIndex = _users.indexWhere((u) => u['id'] == user['id']);
//                 if (userIndex != -1) {
//                   setState(() {
//                     _users[userIndex] = {
//                       ..._users[userIndex],
//                       'name': nameController.text,
//                       'email': emailController.text,
//                       'phone': phoneController.text,
//                       'role': selectedRole,
//                       'avatar': selectedRole == 'Driver' ? Icons.local_shipping : 
//                                selectedRole == 'Admin' ? Icons.admin_panel_settings : Icons.person,
//                     };
//                   });
//                   Navigator.pop(context);
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     SnackBar(
//                       content: const Text('User updated successfully!'),
//                       backgroundColor: Colors.green,
//                       behavior: SnackBarBehavior.floating,
//                       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//                     ),
//                   );
//                 }
//               },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: AppConstants.primaryColor,
//                 foregroundColor: Colors.white,
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//               ),
//               child: const Text('Update'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   void _showDeleteConfirmation(Map<String, dynamic> user) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//         title: const Text(
//           'Delete User',
//           style: TextStyle(fontWeight: FontWeight.w600),
//         ),
//         content: Text('Are you sure you want to delete ${user['name']}? This action cannot be undone.'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: Text(
//               'Cancel',
//               style: TextStyle(color: Colors.grey[600]),
//             ),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               setState(() {
//                 _users.removeWhere((u) => u['id'] == user['id']);
//               });
//               Navigator.pop(context);
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(
//                   content: const Text('User deleted successfully!'),
//                   backgroundColor: Colors.red,
//                   behavior: SnackBarBehavior.floating,
//                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//                 ),
//               );
//             },
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.red,
//               foregroundColor: Colors.white,
//               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//             ),
//             child: const Text('Delete'),
//           ),
//         ],
//       ),
//     );
//   }
// }