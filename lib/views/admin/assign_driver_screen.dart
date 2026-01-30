import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';
// import 'package:vag2_app/models/order.dart';

class AssignDriverScreen extends StatefulWidget {
  const AssignDriverScreen({Key? key}) : super(key: key);

  @override
  State<AssignDriverScreen> createState() => _AssignDriverScreenState();
}

class _AssignDriverScreenState extends State<AssignDriverScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  
  // Driver data
  final List<Driver> _availableDrivers = Driver.generateDummyDrivers();
  final List<DeliveryRoute> _pendingRoutes = DeliveryRoute.generateDummyRoutes();
  final List<DriverAssignment> _assignments = [];
  
  // Form controllers
  final _searchDriverController = TextEditingController();
  final _searchRouteController = TextEditingController();
  
  // Filters
  String _selectedDriverStatus = 'All';
  String _selectedRouteStatus = 'Pending';
  String _selectedPriority = 'All';
  
  final List<String> _driverStatuses = ['All', 'Available', 'Busy', 'Off Duty'];
  final List<String> _routeStatuses = ['All', 'Pending', 'Assigned', 'In Progress', 'Completed'];
  final List<String> _priorities = ['All', 'Urgent', 'High', 'Normal', 'Low'];

@override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  AppConstants.surfaceColor,
      appBar: PlatformAppBar(
        title: 'Assign Driver',
        backgroundColor: Colors.white,
        foregroundColor: AppConstants.textColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                children: [
                  // _buildFiltersSection(),
                  const SizedBox(height: 16),
                  _buildDriversSection(),
                ],
              ),
            ),
    );
  }

  Widget _buildFiltersSection() {
    return Container(
            margin: const EdgeInsets.only(right: 24,left: 24,top: 15,bottom: 11),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            spreadRadius: 0,
            blurRadius: 20,
            offset: const Offset(0, 4),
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
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.filter_list,
                  color: AppConstants.primaryColor,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'Filters',
                style: AppTextStyles.heading2.copyWith(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: AppConstants.textColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _buildStyledDropdown(
                  value: _selectedDriverStatus,
                  label: 'Driver Status',
                  icon: Icons.person,
                  items: _driverStatuses,
                  onChanged: (value) {
                    setState(() {
                      _selectedDriverStatus = value!;
                    });
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStyledDropdown(
                  value: _selectedRouteStatus,
                  label: 'Route Status',
                  icon: Icons.route,
                  items: _routeStatuses,
                  onChanged: (value) {
                    setState(() {
                      _selectedRouteStatus = value!;
                    });
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildStyledDropdown(
            value: _selectedPriority,
            label: 'Priority',
            icon: Icons.flag,
            items: _priorities,
            onChanged: (value) {
              setState(() {
                _selectedPriority = value!;
              });
            },
            showPriorityColors: true,
          ),
        ],
      ),
    );
  }

  Widget _buildStyledDropdown({
    required String value,
    required String label,
    required IconData icon,
    required List<String> items,
    required Function(String?) onChanged,
    bool showPriorityColors = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.grey.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: DropdownButtonFormField<String>(
        value: value,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: AppTextStyles.bodyText.copyWith(
            color: AppConstants.lightTextColor,
            fontSize: 14,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 0, vertical: 14),
          prefixIcon: Padding(
            padding: const EdgeInsets.only(left: 8, right: 10),
            child: Icon(
              icon,
              color: AppConstants.primaryColor,
              size: 20,
            ),
          ),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 30,
            minHeight: 20,
          ),
        ),
        items: items.map((item) {
          return DropdownMenuItem(
            value: item,
            child: Row(
              children: [
                if (showPriorityColors && item != 'All') ...[
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: _getPriorityColor(item),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
                Text(
                  item,
                  style: AppTextStyles.bodyText.copyWith(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
        onChanged: onChanged,
        dropdownColor: Colors.white,
        style: AppTextStyles.bodyText,
        icon: const Padding(
          padding: EdgeInsets.only(right: 12), // move it left
          child: Icon(
            Icons.keyboard_arrow_down,
            color: Color.fromARGB(255, 180, 180, 180),
            size: 18,
          ),
        ),
      ),
    );
  }

  Widget _buildDriversSection() {
    final filteredDrivers = _getFilteredDrivers();
    
    return Container(
            margin: const EdgeInsets.only(right: 24,left: 24,bottom: 15),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            spreadRadius: 0,
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppConstants.primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.people,
                      color: AppConstants.primaryColor,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Available Drivers',
                        style: AppTextStyles.heading2.copyWith(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: AppConstants.textColor,
                        ),
                      ),
                      Text(
                        '${filteredDrivers.length} drivers found',
                        style: AppTextStyles.bodyText.copyWith(
                          color: AppConstants.lightTextColor,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(width: 12),

              // Container(
              //   padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
              //   decoration: BoxDecoration(
              //       color: 
              //         AppConstants.primaryColor.withOpacity(0.8),
                    
                  
              //     borderRadius: BorderRadius.circular(15),
                  // boxShadow: [
                  //   BoxShadow(
                  //     color: AppConstants.primaryColor.withOpacity(0.3),
                  //     spreadRadius: 0,
                  //     blurRadius: 12,
                  //     offset: const Offset(0, 4),
                  //   ),
                  // ],
                // ),
                // child: Text(
                //   ' Assign All ',
                //   style: AppTextStyles.bodyText.copyWith(
                //     color: Colors.white,
                //     fontWeight: FontWeight.w600,
                //     fontSize: 11,
                //   ),
                // ),
              // ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            decoration: BoxDecoration(
              color: AppConstants.surfaceColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: TextField(
              controller: _searchDriverController,
              onChanged: (value) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Search drivers by name or phone...',
                hintStyle: AppTextStyles.bodyText.copyWith(
                  color: Colors.grey[500],
                ),
                prefixIcon: Icon(
                  Icons.search,
                  color: Colors.grey[500],
                  size: 20,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
          ),
          const SizedBox(height: AppDimensions.spacingSmall),
          ...filteredDrivers.map((driver) => _buildDriverCard(driver)).toList(),
          
          if (filteredDrivers.isEmpty)
            Container(
              padding: const EdgeInsets.all(AppDimensions.spacingLarge),
              child: Column(
                children: [
                  Icon(
                    Icons.search_off,
                    size: 48,
                    color: AppConstants.lightTextColor.withOpacity(0.5),
                  ),
                  const SizedBox(height: AppDimensions.spacingSmall),
                  Text(
                    'No drivers found',
                    style: AppTextStyles.bodyText.copyWith(
                      color: AppConstants.lightTextColor,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    'Try adjusting your filters',
                    style: AppTextStyles.bodyText.copyWith(
                      color: AppConstants.lightTextColor.withOpacity(0.7),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            
        ],
        
      ),
    );
  }

  Widget _buildDriverCard(Driver driver) {
  final isAssigned = _assignments.any((assignment) => assignment.driverId == driver.id);

  return Container(
    margin: const EdgeInsets.symmetric(vertical: 6),
    padding: const EdgeInsets.all(AppDimensions.spacingSmall),
    decoration: BoxDecoration(
      gradient: isAssigned
          ? LinearGradient(
              colors: [
                AppConstants.primaryColor.withOpacity(0.12),
                AppConstants.primaryColor.withOpacity(0.05),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            )
          : LinearGradient(
              colors: [
                Colors.grey.withOpacity(0.03),
                Colors.grey.withOpacity(0.015),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(
        color: isAssigned
            ? AppConstants.primaryColor.withOpacity(0.35)
            : Colors.grey.withOpacity(0.18),
        width: 1.2,
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.03),
          blurRadius: 8,
          offset: const Offset(0, 3),
        )
      ],
    ),
    child: Row(
      children: [
        // Profile Icon
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                _getStatusColor(driver.status),
                _getStatusColor(driver.status).withOpacity(0.85),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: _getStatusColor(driver.status).withOpacity(0.4),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Center(
            child: Text(
              driver.name.substring(0, 1).toUpperCase(),
              style: AppTextStyles.bodyTextBold.copyWith(
                color: Colors.white,
                fontSize: 17,
              ),
            ),
          ),
        ),
        const SizedBox(width: AppDimensions.spacingMedium),

        // Driver Info
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      driver.name,
                      style: AppTextStyles.bodyTextBold.copyWith(fontSize: 15),
                    ),
                  ),
                  if (isAssigned)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppConstants.primaryColor,
                            AppConstants.primaryColor.withOpacity(0.85),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'ASSIGNED',
                        style: AppTextStyles.bodyText.copyWith(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              ),

              const SizedBox(height: 4),

              // Phone number
              Row(
                children: [
                  Icon(Icons.phone, size: 12, color: AppConstants.lightTextColor),
                  const SizedBox(width: 4),
                  Text(
                    driver.phone,
                    style: AppTextStyles.bodyText.copyWith(
                      color: AppConstants.lightTextColor,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 6),

              // Status & Rating
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: _getStatusColor(driver.status).withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: _getStatusColor(driver.status).withOpacity(0.35),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 5,
                          height: 5,
                          decoration: BoxDecoration(
                            color: _getStatusColor(driver.status),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          driver.status,
                          style: AppTextStyles.bodyText.copyWith(
                            color: _getStatusColor(driver.status),
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Icon(Icons.star, size: 14, color: AppConstants.warningColor),
                      const SizedBox(width: 3),
                      Text(
                        driver.rating.toStringAsFixed(1),
                        style: AppTextStyles.bodyText.copyWith(
                          color: AppConstants.textColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),

        // Assign button if not assigned
        if (!isAssigned)
          IconButton(
            onPressed: () => _showSelectRouteDialog(driver),
            icon: Icon(Icons.assignment_add, size: 20, color: AppConstants.primaryColor),
            tooltip: 'Assign Route',
          ),
      ],
    ),
  );
}

  Widget _buildRoutesSection() {
    final filteredRoutes = _getFilteredRoutes();
    
    return Container(
      padding: const EdgeInsets.all(AppDimensions.spacingMedium),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Delivery Routes (${filteredRoutes.length})',
            style: AppTextStyles.bodyTextBold.copyWith(fontSize: 18),
          ),
          const SizedBox(height: AppDimensions.spacingMedium),
          TextFormField(
            controller: _searchRouteController,
            decoration: const InputDecoration(
              labelText: 'Search routes...',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.search),
            ),
            onChanged: (value) => setState(() {}),
          ),
          const SizedBox(height: AppDimensions.spacingMedium),
          if (filteredRoutes.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(AppDimensions.spacingLarge),
                child: Text(
                  'No routes found',
                  style: AppTextStyles.bodyText.copyWith(
                    color: AppConstants.lightTextColor,
                  ),
                ),
              ),
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: filteredRoutes.length,
              separatorBuilder: (context, index) => const SizedBox(height: AppDimensions.spacingSmall),
              itemBuilder: (context, index) => _buildRouteCard(filteredRoutes[index]),
            ),
        ],
      ),
    );
  }

  Widget _buildRouteCard(DeliveryRoute route) {
    final isAssigned = _assignments.any((assignment) => assignment.routeId == route.id);
    
    return Container(
      padding: const EdgeInsets.all(AppDimensions.spacingMedium),
      decoration: BoxDecoration(
        color: isAssigned ? AppConstants.successColor.withOpacity(0.1) : Colors.grey.withOpacity(0.05),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isAssigned ? AppConstants.successColor : Colors.grey.withOpacity(0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                route.routeName,
                style: AppTextStyles.bodyTextBold,
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: _getPriorityColor(route.priority).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  route.priority,
                  style: AppTextStyles.labelText.copyWith(
                    color: _getPriorityColor(route.priority),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '${route.orderCount} orders • ${route.estimatedDuration}',
            style: AppTextStyles.bodyText.copyWith(
              color: AppConstants.lightTextColor,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            route.area,
            style: AppTextStyles.bodyText,
          ),
          if (route.specialInstructions != null && route.specialInstructions!.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              'Note: ${route.specialInstructions}',
              style: AppTextStyles.labelText.copyWith(
                color: AppConstants.secondaryColor,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
          if (!isAssigned && route.status == 'Pending')
            Align(
              alignment: Alignment.centerRight,
              child: IconButton(
                onPressed: () => _selectRoute(route),
                icon: const Icon(Icons.add_circle),
                style: IconButton.styleFrom(
                  backgroundColor: AppConstants.primaryColor,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildAssignmentsSection() {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.spacingMedium),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Current Assignments (${_assignments.length})',
                style: AppTextStyles.bodyTextBold.copyWith(fontSize: 18),
              ),
              if (_assignments.isNotEmpty)
                TextButton(
                  onPressed: _clearAllAssignments,
                  child: Text(
                    'Clear All',
                    style: TextStyle(color: AppConstants.errorColor),
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppDimensions.spacingMedium),
          if (_assignments.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(AppDimensions.spacingLarge),
                child: Column(
                  children: [
                    Icon(
                      Icons.assignment,
                      size: 48,
                      color: AppConstants.lightTextColor,
                    ),
                    const SizedBox(height: AppDimensions.spacingSmall),
                    Text(
                      'No assignments yet',
                      style: AppTextStyles.bodyText.copyWith(
                        color: AppConstants.lightTextColor,
                      ),
                    ),
                    const SizedBox(height: AppDimensions.spacingSmall),
                    Text(
                      'Select drivers and routes to create assignments',
                      style: AppTextStyles.labelText.copyWith(
                        color: AppConstants.lightTextColor,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _assignments.length,
              separatorBuilder: (context, index) => const SizedBox(height: AppDimensions.spacingSmall),
              itemBuilder: (context, index) => _buildAssignmentCard(_assignments[index], index),
            ),
        ],
      ),
    );
  }

  Widget _buildAssignmentCard(DriverAssignment assignment, int index) {
    final driver = _availableDrivers.firstWhere((d) => d.id == assignment.driverId);
    final route = _pendingRoutes.firstWhere((r) => r.id == assignment.routeId);
    
    return Container(
      padding: const EdgeInsets.all(AppDimensions.spacingMedium),
      decoration: BoxDecoration(
        color: AppConstants.primaryColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppConstants.primaryColor.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Assignment #${index + 1}',
                style: AppTextStyles.bodyTextBold.copyWith(
                  color: AppConstants.primaryColor,
                ),
              ),
              IconButton(
                onPressed: () => _removeAssignment(index),
                icon: const Icon(Icons.close, size: 20),
                style: IconButton.styleFrom(
                  backgroundColor: AppConstants.errorColor.withOpacity(0.1),
                  foregroundColor: AppConstants.errorColor,
                  minimumSize: const Size(32, 32),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.spacingSmall),
          Row(
            children: [
              Icon(Icons.person, size: 16, color: AppConstants.lightTextColor),
              const SizedBox(width: 4),
              Text(
                'Driver: ${driver.name}',
                style: AppTextStyles.bodyText,
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(Icons.route, size: 16, color: AppConstants.lightTextColor),
              const SizedBox(width: 4),
              Text(
                'Route: ${route.routeName}',
                style: AppTextStyles.bodyText,
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(Icons.location_on, size: 16, color: AppConstants.lightTextColor),
              const SizedBox(width: 4),
              Text(
                'Area: ${route.area}',
                style: AppTextStyles.bodyText,
              ),
            ],
          ),
          if (assignment.notes != null && assignment.notes!.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              'Notes: ${assignment.notes}',
              style: AppTextStyles.labelText.copyWith(
                color: AppConstants.secondaryColor,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _assignments.isNotEmpty ? _saveAssignments : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppConstants.primaryColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              'Save Assignments (${_assignments.length})',
              style: AppTextStyles.bodyTextBold,
            ),
          ),
        ),
        const SizedBox(height: AppDimensions.spacingSmall),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: () => Navigator.pop(context),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppConstants.primaryColor,
              side: BorderSide(color: AppConstants.primaryColor),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              'Cancel',
              style: AppTextStyles.bodyTextBold,
            ),
          ),
        ),
      ],
    );
  }

  // Helper methods
  List<Driver> _getFilteredDrivers() {
    var filtered = _availableDrivers.where((driver) {
      final matchesStatus = _selectedDriverStatus == 'All' || driver.status == _selectedDriverStatus;
      final matchesSearch = _searchDriverController.text.isEmpty ||
          driver.name.toLowerCase().contains(_searchDriverController.text.toLowerCase()) ||
          driver.phone.contains(_searchDriverController.text);
      return matchesStatus && matchesSearch;
    }).toList();
    
    return filtered;
  }

  List<DeliveryRoute> _getFilteredRoutes() {
    var filtered = _pendingRoutes.where((route) {
      final matchesStatus = _selectedRouteStatus == 'All' || route.status == _selectedRouteStatus;
      final matchesPriority = _selectedPriority == 'All' || route.priority == _selectedPriority;
      final matchesSearch = _searchRouteController.text.isEmpty ||
          route.routeName.toLowerCase().contains(_searchRouteController.text.toLowerCase()) ||
          route.area.toLowerCase().contains(_searchRouteController.text.toLowerCase());
      return matchesStatus && matchesPriority && matchesSearch;
    }).toList();
    
    return filtered;
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'available':
        return AppConstants.successColor;
      case 'busy':
        return AppConstants.warningColor;
      case 'off duty':
        return AppConstants.lightTextColor;
      default:
        return AppConstants.primaryColor;
    }
  }

  Color _getPriorityColor(String priority) {
    switch (priority.toLowerCase()) {
      case 'urgent':
        return AppConstants.errorColor;
      case 'high':
        return AppConstants.warningColor;
      case 'normal':
        return AppConstants.primaryColor;
      case 'low':
        return AppConstants.lightTextColor;
      default:
        return AppConstants.primaryColor;
    }
  }

  void _selectDriver(Driver driver) {
    // Show dialog to select route for this driver
    _showRouteSelectionDialog(driver);
  }

  void _selectRoute(DeliveryRoute route) {
    // Show dialog to select driver for this route
    _showDriverSelectionDialog(route);
  }

  void _showSelectRouteDialog(Driver driver) {
    _showRouteSelectionDialog(driver);
  }

  void _showRouteSelectionDialog(Driver driver) {
    final availableRoutes = _pendingRoutes.where((route) => 
        route.status == 'Pending' && 
        !_assignments.any((assignment) => assignment.routeId == route.id)
    ).toList();

    showDialog(
      context: context,
      builder: (context) => _RouteSelectionDialog(
        driver: driver,
        availableRoutes: availableRoutes,
        onRouteSelected: (route, notes) {
          setState(() {
            _assignments.add(DriverAssignment(
              id: DateTime.now().millisecondsSinceEpoch.toString(),
              driverId: driver.id,
              routeId: route.id,
              assignedAt: DateTime.now(),
              notes: notes,
            ));
          });
        },
      ),
    );
  }

  void _showDriverSelectionDialog(DeliveryRoute route) {
    final availableDrivers = _availableDrivers.where((driver) => 
        driver.status == 'Available' && 
        !_assignments.any((assignment) => assignment.driverId == driver.id)
    ).toList();

    showDialog(
      context: context,
      builder: (context) => _DriverSelectionDialog(
        route: route,
        availableDrivers: availableDrivers,
        onDriverSelected: (driver, notes) {
          setState(() {
            _assignments.add(DriverAssignment(
              id: DateTime.now().millisecondsSinceEpoch.toString(),
              driverId: driver.id,
              routeId: route.id,
              assignedAt: DateTime.now(),
              notes: notes,
            ));
          });
        },
      ),
    );
  }

  void _showAddDriverDialog() {
    showDialog(
      context: context,
      builder: (context) => _AddDriverDialog(
        onDriverAdded: (driver) {
          setState(() {
            _availableDrivers.add(driver);
          });
        },
      ),
    );
  }

  void _removeAssignment(int index) {
    setState(() {
      _assignments.removeAt(index);
    });
  }

  void _clearAllAssignments() {
    setState(() {
      _assignments.clear();
    });
  }

  void _saveAssignments() async {
    if (_assignments.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No assignments to save'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // Here you would save the assignments to your backend/database
      await Future.delayed(const Duration(seconds: 2)); // Simulate API call

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${_assignments.length} assignments saved successfully!'),
            backgroundColor: AppConstants.successColor,
          ),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to save assignments: $e'),
            backgroundColor: AppConstants.errorColor,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }


}

// Dialog classes
class _RouteSelectionDialog extends StatefulWidget {
  final Driver driver;
  final List<DeliveryRoute> availableRoutes;
  final Function(DeliveryRoute, String?) onRouteSelected;

  const _RouteSelectionDialog({
    required this.driver,
    required this.availableRoutes,
    required this.onRouteSelected,
  });

  @override
  State<_RouteSelectionDialog> createState() => _RouteSelectionDialogState();
}

class _RouteSelectionDialogState extends State<_RouteSelectionDialog> {
  DeliveryRoute? _selectedRoute;
  final _notesController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Assign Route to ${widget.driver.name}'),
      content: SizedBox(
        width: double.maxFinite,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<DeliveryRoute>(
  value: _selectedRoute,
  isExpanded: true, // Allow the item to expand to the full width
  decoration: const InputDecoration(
    labelText: 'Select Route',
    border: OutlineInputBorder(),
  ),
  items: widget.availableRoutes.map((route) {
    return DropdownMenuItem(
      value: route,
      child: Row( // A Row is needed to host the Expanded widget
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              // This helps vertically center the text lines
              mainAxisAlignment: MainAxisAlignment.center, 
              children: [
                Text(
                  route.routeName,
                  
                  // This will add '...' if the text is too long
                  overflow: TextOverflow.ellipsis, 
                  style: AppTextStyles.bodyText.copyWith(
                    fontSize: 13,
                    height:1,
                  ),
                ),
                Text(
                  '${route.area} • ${route.orderCount} orders',
               overflow: TextOverflow.ellipsis,

                  style: AppTextStyles.labelText.copyWith(
                    color: AppConstants.lightTextColor,
                    fontSize: 10,
                    height: 1,
                  ),
                         )            
                          ],
            ),
          ),
        ],
      ),
    );
  }).toList(),
  onChanged: (value) {
    setState(() {
      _selectedRoute = value;
    });
  },
),
            const SizedBox(height: AppDimensions.spacingSmall),
            TextFormField(
              controller: _notesController,
              decoration: const InputDecoration(
                labelText: 'Notes (Optional)',
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _selectedRoute != null ? _assignRoute : null,
          child: const Text('Assign'),
        ),
      ],
    );
  }

  void _assignRoute() {
    if (_selectedRoute != null) {
      widget.onRouteSelected(_selectedRoute!, _notesController.text);
      Navigator.pop(context);
    }
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }
}

class _DriverSelectionDialog extends StatefulWidget {
  final DeliveryRoute route;
  final List<Driver> availableDrivers;
  final Function(Driver, String?) onDriverSelected;

  const _DriverSelectionDialog({
    required this.route,
    required this.availableDrivers,
    required this.onDriverSelected,
  });

  @override
  State<_DriverSelectionDialog> createState() => _DriverSelectionDialogState();
}

class _DriverSelectionDialogState extends State<_DriverSelectionDialog> {
  Driver? _selectedDriver;
  final _notesController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Assign Driver to ${widget.route.routeName}'),
      content: SizedBox(
        width: double.maxFinite,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<Driver>(
              value: _selectedDriver,
              decoration: const InputDecoration(
                labelText: 'Select Driver',
                border: OutlineInputBorder(),
              ),
              items: widget.availableDrivers.map((driver) {
                return DropdownMenuItem(
                  value: driver,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(driver.name),
                      Text(
                        '${driver.phone} • ${driver.completedDeliveries} deliveries',
                        style: AppTextStyles.labelText.copyWith(
                          color: AppConstants.lightTextColor,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedDriver = value;
                });
              },
            ),
            const SizedBox(height: AppDimensions.spacingMedium),
            TextFormField(
              controller: _notesController,
              decoration: const InputDecoration(
                labelText: 'Notes (Optional)',
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _selectedDriver != null ? _assignDriver : null,
          child: const Text('Assign'),
        ),
      ],
    );
  }

  void _assignDriver() {
    if (_selectedDriver != null) {
      widget.onDriverSelected(_selectedDriver!, _notesController.text);
      Navigator.pop(context);
    }
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }
}

class _AddDriverDialog extends StatefulWidget {
  final Function(Driver) onDriverAdded;

  const _AddDriverDialog({
    required this.onDriverAdded,
  });

  @override
  State<_AddDriverDialog> createState() => _AddDriverDialogState();
}

class _AddDriverDialogState extends State<_AddDriverDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _vehicleController = TextEditingController();
  String _selectedStatus = 'Available';
  final List<String> _statuses = ['Available', 'Busy', 'Off Duty'];

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add New Driver'),
      content: SizedBox(
        width: double.maxFinite,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Driver Name',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter driver name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppDimensions.spacingMedium),
              TextFormField(
                controller: _phoneController,
                decoration: const InputDecoration(
                  labelText: 'Phone Number',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.phone),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter phone number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppDimensions.spacingMedium),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email (Optional)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
              ),
              const SizedBox(height: AppDimensions.spacingMedium),
              TextFormField(
                controller: _vehicleController,
                decoration: const InputDecoration(
                  labelText: 'Vehicle Info',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.directions_car),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter vehicle information';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppDimensions.spacingMedium),
              DropdownButtonFormField<String>(
                value: _selectedStatus,
                decoration: const InputDecoration(
                  labelText: 'Status',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.info),
                ),
                items: _statuses.map((status) {
                  return DropdownMenuItem(
                    value: status,
                    child: Text(status),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedStatus = value!;
                  });
                },
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _addDriver,
          child: const Text('Add Driver'),
        ),
      ],
    );
  }

  void _addDriver() {
    if (_formKey.currentState!.validate()) {
      final driver = Driver(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: _nameController.text,
        phone: _phoneController.text,
        email: _emailController.text.isEmpty ? null : _emailController.text,
        vehicleInfo: _vehicleController.text,
        status: _selectedStatus,
        completedDeliveries: 0,
        rating: 5.0,
      );
      widget.onDriverAdded(driver);
      Navigator.pop(context);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _vehicleController.dispose();
    super.dispose();
  }
}

// Data models
class Driver {
  final String id;
  final String name;
  final String phone;
  final String? email;
  final String vehicleInfo;
  final String status;
  final int completedDeliveries;
  final double rating;

  Driver({
    required this.id,
    required this.name,
    required this.phone,
    this.email,
    required this.vehicleInfo,
    required this.status,
    required this.completedDeliveries,
    required this.rating,
  });

  static List<Driver> generateDummyDrivers() {
    return [
      Driver(
        id: '1',
        name: 'Ahmad Rahman',
        phone: '+60123456789',
        email: 'ahmad@example.com',
        vehicleInfo: 'Honda City - ABC1234',
        status: 'Available',
        completedDeliveries: 45,
        rating: 4.8,
      ),
      Driver(
        id: '2',
        name: 'Siti Nurhaliza',
        phone: '+60198765432',
        email: 'siti@example.com',
        vehicleInfo: 'Toyota Vios - XYZ5678',
        status: 'Busy',
        completedDeliveries: 32,
        rating: 4.9,
      ),
      Driver(
        id: '3',
        name: 'Raj Kumar',
        phone: '+60187654321',
        vehicleInfo: 'Perodua Myvi - DEF9012',
        status: 'Available',
        completedDeliveries: 28,
        rating: 4.7,
      ),
      Driver(
        id: '4',
        name: 'Lim Wei Ming',
        phone: '+60176543210',
        vehicleInfo: 'Nissan Almera - GHI3456',
        status: 'Off Duty',
        completedDeliveries: 51,
        rating: 4.6,
      ),
    ];
  }
}

class DeliveryRoute {
  final String id;
  final String routeName;
  final String area;
  final int orderCount;
  final String estimatedDuration;
  final String priority;
  final String status;
  final String? specialInstructions;

  DeliveryRoute({
    required this.id,
    required this.routeName,
    required this.area,
    required this.orderCount,
    required this.estimatedDuration,
    required this.priority,
    required this.status,
    this.specialInstructions,
  });

  static List<DeliveryRoute> generateDummyRoutes() {
    return [
      DeliveryRoute(
        id: '1',
        routeName: 'Route A - North',
        area: 'Kepong, Segambut, Mont Kiara',
        orderCount: 8,
        estimatedDuration: '2.5 hours',
        priority: 'High',
        status: 'Pending',
        specialInstructions: 'Fragile items in orders #1234, #1235',
      ),
      DeliveryRoute(
        id: '2',
        routeName: 'Route B - South',
        area: 'Cheras, Kajang, Bangi',
        orderCount: 12,
        estimatedDuration: '3 hours',
        priority: 'Normal',
        status: 'Pending',
      ),
      DeliveryRoute(
        id: '3',
        routeName: 'Route C - East',
        area: 'Ampang, Wangsa Maju, Setapak',
        orderCount: 6,
        estimatedDuration: '2 hours',
        priority: 'Urgent',
        status: 'Pending',
        specialInstructions: 'Time-sensitive deliveries',
      ),
      DeliveryRoute(
        id: '4',
        routeName: 'Route D - West',
        area: 'Petaling Jaya, Subang, Shah Alam',
        orderCount: 10,
        estimatedDuration: '2.8 hours',
        priority: 'Normal',
        status: 'Assigned',
      ),
    ];
  }
}

class DriverAssignment {
  final String id;
  final String driverId;
  final String routeId;
  final DateTime assignedAt;
  final String? notes;

  DriverAssignment({
    required this.id,
    required this.driverId,
    required this.routeId,
    required this.assignedAt,
    this.notes,
  });
}