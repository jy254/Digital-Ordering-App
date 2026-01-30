import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';
import 'package:vag2_app/views/admin/add_driver_screen.dart';

class ViewDriversScreen extends StatefulWidget {
  const ViewDriversScreen({Key? key}) : super(key: key);

  @override
  State<ViewDriversScreen> createState() => _ViewDriversScreenState();
}

class _ViewDriversScreenState extends State<ViewDriversScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedStatus = 'All';
  final List<String> _statusFilters = ['All', 'Active', 'On Delivery', 'Inactive'];

  // Mock data with IDs for proper management
  final List<Map<String, dynamic>> _drivers = [
    {
      'id': '1',
      'name': 'John Smith',
      'email': 'john.smith@email.com',
      'phone': '+1 234 567 8901',
      'address': '123 Main St, City',
      'status': 'Active',
      'vehicle': 'Honda Civic - ABC123',
      'vehicleType': 'Car',
      'vehicleModel': 'Honda Civic',
      'vehiclePlate': 'ABC123',
      'licenseNumber': 'DL123456789',
      'emergencyContact': '+1 234 567 8900',
      'rating': 4.8,
      'totalDeliveries': 245,
      'joinDate': '2023-01-15',
      'lastDelivery': '2025-08-19 14:30',
    },
    {
      'id': '2',
      'name': 'Sarah Johnson',
      'email': 'sarah.johnson@example.com',
      'phone': '+1 234-567-8902',
      'address': '456 Oak Ave, Town',
      'status': 'On Delivery',
      'vehicle': 'Honda Civic - XYZ789',
      'vehicleType': 'Car',
      'vehicleModel': 'Honda Civic',
      'vehiclePlate': 'XYZ789',
      'licenseNumber': 'DL987654321',
      'emergencyContact': '+1 234 567 8901',
      'rating': 4.9,
      'totalDeliveries': 203,
      'joinDate': '2023-04-20',
      'lastDelivery': '2025-08-18 16:15',
    },
    {
      'id': '3',
      'name': 'Mike Wilson',
      'email': 'mike.wilson@example.com',
      'phone': '+1 234-567-8903',
      'address': '789 Pine St, Village',
      'status': 'Inactive',
      'vehicle': 'Ford Focus - DEF456',
      'vehicleType': 'Car',
      'vehicleModel': 'Ford Focus',
      'vehiclePlate': 'DEF456',
      'licenseNumber': 'DL456789123',
      'emergencyContact': '+1 234 567 8902',
      'rating': 4.6,
      'totalDeliveries': 89,
      'joinDate': '2023-08-10',
      'lastDelivery': '2025-07-18 11:45',
    },
  ];

  List<Map<String, dynamic>> get _filteredDrivers {
    return _drivers.where((driver) {
      final matchesSearch = driver['name'].toLowerCase().contains(_searchQuery.toLowerCase()) ||
          driver['email'].toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesStatus = _selectedStatus == 'All' || driver['status'] == _selectedStatus;
      return matchesSearch && matchesStatus;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:AppConstants.surfaceColor,
      appBar: PlatformAppBar(
        title: 'Drivers',
        backgroundColor: Colors.white,
        foregroundColor: AppConstants.textColor,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _navigateToAddDriver(),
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
                      hintText: 'Search drivers...',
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
                
                // Status Filter Label
                Padding(
                  padding: const EdgeInsets.only(left: 4.0, bottom: 4.0),
                  child: Text(
                    'Status',
                    style: AppTextStyles.bodyTextLink.copyWith(
                      color: Colors.grey,
                      fontSize: 10,
                    ),
                  ),
                ),
                
                // Status Filter Pills
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _statusFilters.map((status) => _buildFilterPill(status)).toList(),
                  ),
                ),
              ],
            ),
          ),
          // Drivers List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(AppDimensions.spacingSmall),
              itemCount: _filteredDrivers.length,
              itemBuilder: (context, index) {
                final driver = _filteredDrivers[index];
                return _buildDriverCard(driver);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterPill(String filter) {
    final isSelected = _selectedStatus == filter;
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: () => setState(() => _selectedStatus = filter),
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

  Widget _buildDriverCard(Map<String, dynamic> driver) {
    return Container(
      margin: const EdgeInsets.only(right: 10, left: 10, bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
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
              driver['name'][0].toUpperCase(),
              style: AppTextStyles.bodyText.copyWith(
                color: AppConstants.primaryColor,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ),
        ),
        title: Text(
          driver['name'],
          style: AppTextStyles.bodyText.copyWith(
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // const SizedBox(height: 6),
            Text(
              driver['email'],
              style: AppTextStyles.bodyText.copyWith(
                color: Colors.grey[600],
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              driver['vehicle'],
              style: AppTextStyles.bodyText.copyWith(
                color:AppConstants.lightTextColor,
                fontSize: 11,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                _buildStatusBadge(driver['status']),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.amber.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 14),
                      const SizedBox(width: 4),
                      Text(
                        driver['rating'].toString(),
                        style: AppTextStyles.bodyText.copyWith(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.amber[700],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
        trailing: PopupMenuButton<String>(
          icon: Icon(
            Icons.more_vert,
            color: Colors.grey[600],
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          onSelected: (value) {
            switch (value) {
              case 'view':
                _showDriverDetails(driver);
                break;
              case 'edit':
                _navigateToEditDriver(driver);
                break;
              case 'delete':
                _showDeleteDriverDialog(driver);
                break;
            }
          },
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: 'view',
              child: Row(
                children: [
                  Icon(Icons.visibility, size: 20),
                  SizedBox(width: 8),
                  Text('View Details'),
                ],
              ),
            ),
            const PopupMenuItem(
              value: 'edit',
              child: Row(
                children: [
                  Icon(Icons.edit, size: 20),
                  SizedBox(width: 8),
                  Text('Edit'),
                ],
              ),
            ),
            const PopupMenuItem(
              value: 'delete',
              child: Row(
                children: [
                  Icon(Icons.delete, size: 20, color: Colors.red),
                  SizedBox(width: 8),
                  Text('Delete', style: TextStyle(color: Colors.red)),
                ],
              ),
            ),
          ],
        ),
        onTap: () => _showDriverDetails(driver),
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color color;
    switch (status) {
      case 'Active':
        color = Colors.green;
        break;
      case 'On Delivery':
        color = Colors.blue;
        break;
      case 'Inactive':
        color = Colors.grey;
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
        status,
        style: AppTextStyles.bodyText.copyWith(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }

  void _navigateToAddDriver() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AddDriverScreen(),
      ),
    ).then((newDriver) {
      if (newDriver != null && newDriver is Map<String, dynamic>) {
        setState(() {
          _drivers.add(newDriver);
        });
      }
    });
  }

  void _navigateToEditDriver(Map<String, dynamic> driver) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddDriverScreen(driver: driver),
      ),
    ).then((updatedDriver) {
      if (updatedDriver != null && updatedDriver is Map<String, dynamic>) {
        setState(() {
          final index = _drivers.indexWhere((d) => d['id'] == updatedDriver['id']);
          if (index != -1) {
            _drivers[index] = updatedDriver;
          }
        });
      }
    });
  }

  // --- REFACTORED METHOD ---
  // Replaced the old dialog with a more modern and organized bottom sheet.
  void _showDriverDetails(Map<String, dynamic> driver) {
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
                  // Title and Status
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(driver['name'], style: AppTextStyles.subheading),
                      _buildStatusBadge(driver['status']),
                    ],
                  ),
                  Divider(
  color: Colors.grey, // Optional: Set the color of the divider
  thickness: 0.5,     // Optional: Set the thickness of the divider
  height: 20.0,      // Optional: Set the height of the space occupied by the divider
  indent: 1.0,      // Optional: Set the start indentation
  endIndent: 1.0,   // Optional: Set the end indentation
),
                                   const SizedBox(height: 10),
 
                  // Sections with aligned details
                  _buildDetailSection("Contact Information", children: [
                    _buildDetailTableRow('Email', driver['email']),
                    _buildDetailTableRow('Phone', driver['phone']),
                    _buildDetailTableRow('Emergency', driver['emergencyContact']),
                    _buildDetailTableRow('Address', driver['address']),
                  ]),
                                    const SizedBox(height: 10),

                  Divider(
  color: Colors.grey, // Optional: Set the color of the divider
  thickness: 0.5,     // Optional: Set the thickness of the divider
  height: 20.0,      // Optional: Set the height of the space occupied by the divider
  indent: 1.0,      // Optional: Set the start indentation
  endIndent: 1.0,   // Optional: Set the end indentation
),
                  const SizedBox(height: 10),
                  _buildDetailSection("Vehicle Details", children: [
                    _buildDetailTableRow('Type', driver['vehicleType']),
                    _buildDetailTableRow('Model', driver['vehicleModel']),
                    _buildDetailTableRow('Plate No.', driver['vehiclePlate']),
                    _buildDetailTableRow('License No.', driver['licenseNumber']),
                  ]),
                                    const SizedBox(height: 10),

                  Divider(
  color: Colors.grey, // Optional: Set the color of the divider
  thickness: 0.5,     // Optional: Set the thickness of the divider
  height: 20.0,      // Optional: Set the height of the space occupied by the divider
  indent: 1.0,      // Optional: Set the start indentation
  endIndent: 1.0,   // Optional: Set the end indentation
),
                  const SizedBox(height: 10),
                  _buildDetailSection("Performance", children: [
                    _buildDetailTableRow('Rating', '${driver['rating']} / 5.0'),
                    _buildDetailTableRow('Total Deliveries', '${driver['totalDeliveries']}'),
                    _buildDetailTableRow('Join Date', driver['joinDate']),
                    _buildDetailTableRow('Last Delivery', driver['lastDelivery']),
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
                            _navigateToEditDriver(driver);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppConstants.primaryColor,
                            foregroundColor: Colors.white,
                          ),
                          child: const Text('Edit Driver'),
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

  // --- NEW HELPER --- For creating section titles in the details sheet.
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

  // --- NEW HELPER --- For creating each row in the details table for perfect alignment.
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
  
  void _showDeleteDriverDialog(Map<String, dynamic> driver) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Text(
          'Delete Driver',
          style: AppTextStyles.heading3.copyWith(
            fontWeight: FontWeight.w600,
            color: Colors.red,
          ),
        ),
        content: Text(
          'Are you sure you want to delete "${driver['name']}"? This action cannot be undone.',
          style: AppTextStyles.bodyText,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(color: Colors.grey[600]),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _drivers.removeWhere((d) => d['id'] == driver['id']);
              });
              Navigator.pop(context);
              
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Row(
                    children: [
                      const Icon(Icons.check_circle, color: Colors.white, size: 20),
                      const SizedBox(width: 8),
                      Text('Driver "${driver['name']}" deleted successfully'),
                    ],
                  ),
                  backgroundColor: Colors.green,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Delete',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}