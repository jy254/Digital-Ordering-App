// import 'package:flutter/material.dart';
// import 'package:vag2_app/core/constants.dart';
// import 'package:vag2_app/core/text_styles.dart';
// import 'package:vag2_app/core/responsive_helper.dart';
// import 'package:vag2_app/core/dimensions.dart';
// import 'package:vag2_app/widgets/platform_aware_widget.dart';

// class DriverManagementScreen extends StatefulWidget {
//   const DriverManagementScreen({super.key});

//   @override
//   State<DriverManagementScreen> createState() => _DriverManagementScreenState();
// }

// class _DriverManagementScreenState extends State<DriverManagementScreen> {
//   final TextEditingController _searchController = TextEditingController();
//   String _searchQuery = '';
//   String _selectedStatus = 'All';

//   final List<Map<String, dynamic>> _drivers = [
//     {
//       'id': '1',
//       'name': 'John Driver',
//       'email': 'john.driver@example.com',
//       'phone': '+60123456789',
//       'status': 'Available',
//       'rating': 4.8,
//       'totalDeliveries': 156,
//       'vehicleType': 'Motorcycle',
//       'licenseNumber': 'ABC123',
//       'joinDate': '2024-01-15'
//     },
//     {
//       'id': '2',
//       'name': 'Sarah Express',
//       'email': 'sarah.express@example.com',
//       'phone': '+60198765432',
//       'status': 'On Delivery',
//       'rating': 4.9,
//       'totalDeliveries': 203,
//       'vehicleType': 'Car',
//       'licenseNumber': 'XYZ789',
//       'joinDate': '2024-02-01'
//     },
//     {
//       'id': '3',
//       'name': 'Mike Courier',
//       'email': 'mike.courier@example.com',
//       'phone': '+60187654321',
//       'status': 'Off Duty',
//       'rating': 4.6,
//       'totalDeliveries': 89,
//       'vehicleType': 'Motorcycle',
//       'licenseNumber': 'DEF456',
//       'joinDate': '2024-03-10'
//     },
//   ];

//   List<Map<String, dynamic>> get _filteredDrivers {
//     return _drivers.where((driver) {
//       final matchesSearch = driver['name'].toLowerCase().contains(_searchQuery.toLowerCase()) ||
//           driver['email'].toLowerCase().contains(_searchQuery.toLowerCase());
//       final matchesStatus = _selectedStatus == 'All' || driver['status'] == _selectedStatus;
//       return matchesSearch && matchesStatus;
//     }).toList();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF2F2F7), // iOS background color
//       appBar: AppBar(
//         title: Text(
//           'Driver Management',
//           style: AppTextStyles.heading2.copyWith(
//             color: Colors.black,
//             fontWeight: FontWeight.w600,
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
//             padding: const EdgeInsets.all(16),
//             color: Colors.white,
//             child: Column(
//               children: [
//                 // Search Bar
//                 Container(
//                   decoration: BoxDecoration(
//                     color: const Color(0xFFF2F2F7),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: TextField(
//                     controller: _searchController,
//                     onChanged: (value) => setState(() => _searchQuery = value),
//                     style: AppTextStyles.bodyText,
//                     decoration: InputDecoration(
//                       hintText: 'Search drivers...',
//                       hintStyle: AppTextStyles.bodyText.copyWith(
//                         color: Colors.grey[600],
//                       ),
//                       prefixIcon: Icon(Icons.search, color: Colors.grey[600], size: 20),
//                       border: InputBorder.none,
//                       contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 12),
//                 // Status Filter
//                 SingleChildScrollView(
//                   scrollDirection: Axis.horizontal,
//                   child: Row(
//                     children: ['All', 'Available', 'On Delivery', 'Off Duty'].map((status) {
//                       final isSelected = _selectedStatus == status;
//                       return Padding(
//                         padding: const EdgeInsets.only(right: 8),
//                         child: GestureDetector(
//                           onTap: () => setState(() => _selectedStatus = status),
//                           child: Container(
//                             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                             decoration: BoxDecoration(
//                               color: isSelected ? AppConstants.primaryColor : Colors.grey[200],
//                               borderRadius: BorderRadius.circular(20),
//                             ),
//                             child: Text(
//                               status,
//                               style: AppTextStyles.labelText.copyWith(
//                                 color: isSelected ? Colors.white : Colors.grey[700],
//                                 fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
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
//           // Drivers List
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: ListView.builder(
//                 itemCount: _filteredDrivers.length,
//                 itemBuilder: (context, index) {
//                   final driver = _filteredDrivers[index];
//                   return Padding(
//                     padding: const EdgeInsets.only(bottom: 12),
//                     child: _buildDriverCard(driver),
//                   );
//                 },
//               ),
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
//               blurRadius: 8,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: FloatingActionButton(
//           onPressed: () => _showAddDriverDialog(),
//           backgroundColor: AppConstants.primaryColor,
//           elevation: 0,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16),
//           ),
//           child: const Icon(Icons.person_add, color: Colors.white, size: 24),
//         ),
//       ),
//     );
//   }

//   Widget _buildDriverCard(Map<String, dynamic> driver) {
//     final statusColor = _getStatusColor(driver['status']);

//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.08),
//             blurRadius: 10,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Material(
//         color: Colors.transparent,
//         child: InkWell(
//           borderRadius: BorderRadius.circular(16),
//           onTap: () => _showDriverDetails(driver),
//           child: Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Header Row
//                 Row(
//                   children: [
//                     // Avatar
//                     Container(
//                       width: 50,
//                       height: 50,
//                       decoration: BoxDecoration(
//                         color: statusColor.withOpacity(0.1),
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: Icon(
//                         Icons.local_shipping,
//                         color: statusColor,
//                         size: 24,
//                       ),
//                     ),
//                     const SizedBox(width: 12),
//                     // Driver Info
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             driver['name'],
//                             style: AppTextStyles.heading3.copyWith(
//                               fontWeight: FontWeight.w600,
//                               color: Colors.black87,
//                             ),
//                           ),
//                           const SizedBox(height: 2),
//                           Text(
//                             driver['email'],
//                             style: AppTextStyles.bodyText.copyWith(
//                               color: Colors.grey[600],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     // Status Badge
//                     Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                       decoration: BoxDecoration(
//                         color: statusColor.withOpacity(0.1),
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: Text(
//                         driver['status'],
//                         style: AppTextStyles.labelText.copyWith(
//                           color: statusColor,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 16),
//                 // Stats Row
//                 Row(
//                   children: [
//                     Expanded(
//                       child: _buildStatItem(
//                         Icons.star,
//                         '${driver['rating']}',
//                         'Rating',
//                         Colors.amber,
//                       ),
//                     ),
//                     Expanded(
//                       child: _buildStatItem(
//                         Icons.local_shipping,
//                         '${driver['totalDeliveries']}',
//                         'Deliveries',
//                         AppConstants.primaryColor,
//                       ),
//                     ),
//                     Expanded(
//                       child: _buildStatItem(
//                         Icons.directions_car,
//                         driver['vehicleType'],
//                         'Vehicle',
//                         AppConstants.secondaryColor,
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 12),
//                 // Actions Row
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.end,
//                   children: [
//                     Container(
//                       decoration: BoxDecoration(
//                         color: Colors.grey[100],
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       child: IconButton(
//                         onPressed: () => _showEditDriverDialog(driver),
//                         icon: Icon(
//                           Icons.edit,
//                           color: AppConstants.primaryColor,
//                           size: 20,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 8),
//                     Container(
//                       decoration: BoxDecoration(
//                         color: Colors.grey[100],
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       child: IconButton(
//                         onPressed: () => _showDeleteDriverConfirmation(driver),
//                         icon: Icon(
//                           Icons.delete,
//                           color: AppConstants.errorColor,
//                           size: 20,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildStatItem(IconData icon, String value, String label, Color color) {
//     return Column(
//       children: [
//         Icon(icon, color: color, size: 20),
//         const SizedBox(height: 4),
//         Text(
//           value,
//           style: AppTextStyles.labelText.copyWith(
//             fontWeight: FontWeight.w600,
//             color: Colors.black87,
//           ),
//         ),
//         Text(
//           label,
//           style: AppTextStyles.bodyText.copyWith(
//             color: Colors.grey[600],
//             fontSize: 12,
//           ),
//         ),
//       ],
//     );
//   }

//   Color _getStatusColor(String status) {
//     switch (status) {
//       case 'Available':
//         return AppConstants.successColor;
//       case 'On Delivery':
//         return AppConstants.primaryColor;
//       case 'Off Duty':
//         return AppConstants.lightTextColor;
//       default:
//         return AppConstants.lightTextColor;
//     }
//   }

//   void _showDriverDetails(Map<String, dynamic> driver) {
//     showDialog(
//       context: context,
//       builder: (context) => PlatformDialog(
//         title: 'Driver Details',
//         message:
//             'Name: ${driver['name']}\nEmail: ${driver['email']}\nPhone: ${driver['phone']}\nStatus: ${driver['status']}\nRating: ${driver['rating']} ⭐\nTotal Deliveries: ${driver['totalDeliveries']}\nVehicle: ${driver['vehicleType']}\nLicense: ${driver['licenseNumber']}\nJoin Date: ${driver['joinDate']}',
//         actions: [
//           PlatformButton(
//             text: 'Close',
//             onPressed: () => Navigator.pop(context),
//           ),
//         ],
//       ),
//     );
//   }

//   void _showAddDriverDialog() {
//     final nameController = TextEditingController();
//     final emailController = TextEditingController();
//     final phoneController = TextEditingController();
//     final licenseController = TextEditingController();
//     String selectedVehicle = 'Motorcycle';

//     showDialog(
//       context: context,
//       builder: (context) => StatefulBuilder(
//         builder: (context, setState) => AlertDialog(
//           title: Text('Add New Driver', style: AppTextStyles.heading3),
//           content: SingleChildScrollView(
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 TextField(
//                   controller: nameController,
//                   decoration: InputDecoration(
//                     labelText: 'Full Name',
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: AppDimensions.spacingSmall),
//                 TextField(
//                   controller: emailController,
//                   decoration: InputDecoration(
//                     labelText: 'Email',
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: AppDimensions.spacingSmall),
//                 TextField(
//                   controller: phoneController,
//                   decoration: InputDecoration(
//                     labelText: 'Phone Number',
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: AppDimensions.spacingSmall),
//                 TextField(
//                   controller: licenseController,
//                   decoration: InputDecoration(
//                     labelText: 'License Number',
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: AppDimensions.spacingSmall),
//                 DropdownButtonFormField<String>(
//                   value: selectedVehicle,
//                   items: ['Motorcycle', 'Car', 'Van', 'Truck']
//                       .map((vehicle) => DropdownMenuItem(
//                             value: vehicle,
//                             child: Text(vehicle),
//                           ))
//                       .toList(),
//                   onChanged: (value) => setState(() => selectedVehicle = value ?? 'Motorcycle'),
//                   decoration: InputDecoration(
//                     labelText: 'Vehicle Details',
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           actions: [
//             PlatformButton(
//               text: 'Cancel',
//               onPressed: () => Navigator.pop(context),
//             ),
//             PlatformButton(
//               text: 'Add',
//               onPressed: () {
//                 // Save driver logic here
//                 Navigator.pop(context);
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   void _showEditDriverDialog(Map<String, dynamic> driver) {
//     // Placeholder for editing logic
//   }

//   void _showDeleteDriverConfirmation(Map<String, dynamic> driver) {
//     // Placeholder for delete confirmation
//   }
// }
