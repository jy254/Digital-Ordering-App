import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';

class LateRoutesScreen extends StatefulWidget {
  const LateRoutesScreen({super.key});

  @override
  State<LateRoutesScreen> createState() => _LateRoutesScreenState();
}

class _LateRoutesScreenState extends State<LateRoutesScreen> {
  final List<Map<String, dynamic>> _lateRoutes = [
    {
      'routeId': 'RT-001',
      'routeName': 'Downtown Express',
      'driverName': 'John Driver',
      'driverPhone': '+1234567890',
      'scheduledTime': DateTime.now().subtract(const Duration(hours: 2)),
      'currentTime': DateTime.now(),
      'delayMinutes': 45,
      'totalDeliveries': 8,
      'completedDeliveries': 3,
      'currentLocation': '123 Main Street',
      'nextDelivery': '456 Oak Avenue',
      'estimatedCompletion': DateTime.now().add(const Duration(hours: 1, minutes: 30)),
      'reason': 'Traffic congestion',
      'priority': 'High',
    },
    {
      'routeId': 'RT-002',
      'routeName': 'Suburban Circuit',
      'driverName': 'Mike Courier',
      'driverPhone': '+1234567891',
      'scheduledTime': DateTime.now().subtract(const Duration(hours: 1, minutes: 30)),
      'currentTime': DateTime.now(),
      'delayMinutes': 25,
      'totalDeliveries': 12,
      'completedDeliveries': 7,
      'currentLocation': '789 Pine Road',
      'nextDelivery': '321 Elm Street',
      'estimatedCompletion': DateTime.now().add(const Duration(minutes: 45)),
      'reason': 'Vehicle breakdown (resolved)',
      'priority': 'Medium',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.backgroundColor,
      appBar: PlatformAppBar(
        title: 'Late Routes',
        backgroundColor: AppConstants.backgroundColor,
        foregroundColor: AppConstants.textColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          // Header with count and summary
          Container(
            padding: const EdgeInsets.all(AppDimensions.spacingSmall),
            color: AppConstants.backgroundColor,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${_lateRoutes.length} Routes Behind Schedule',
                            style: AppTextStyles.heading3.copyWith(
                              fontSize:16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          // const SizedBox(height: 2),
                          Text(
                            'Average delay: ${_calculateAverageDelay()} minutes',
                            style: AppTextStyles.bodyText.copyWith(
                              color: AppConstants.primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppConstants.primaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Icon(
                          //   Icons.warning_outlined,
                          //   size: 16,
                          //   color: AppConstants.primaryColor,
                          // ),
                          // const SizedBox(width: 4),
                          Text(
                            'Attention Required',
                            style: AppTextStyles.labelText.copyWith(
                              color: AppConstants.primaryColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                
                // const SizedBox(height: AppDimensions.spacingMedium),
                
                // Quick stats
                // Row(
                //   children: [
                //     Expanded(
                //       child: _buildQuickStat(
                //         'Total Deliveries',
                //         '${_getTotalDeliveries()}',
                //         Icons.local_shipping_outlined,
                //       ),
                //     ),
                //     Expanded(
                //       child: _buildQuickStat(
                //         'Completed',
                //         '${_getCompletedDeliveries()}',
                //         Icons.check_circle_outline,
                //       ),
                //     ),
                //     Expanded(
                //       child: _buildQuickStat(
                //         'Remaining',
                //         '${_getRemainingDeliveries()}',
                //         Icons.pending_outlined,
                //       ),
                //     ),
                //   ],
                // ),
              ],
            ),
          ),
          
          // Routes list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _lateRoutes.length,
              itemBuilder: (context, index) {
                final route = _lateRoutes[index];
                return _buildRouteCard(route, index);
              },
            ),
          ),
        ],
      ),
    );
  }

  // Widget _buildQuickStat(String label, String value, IconData icon) {
  //   return Container(
  //     padding: const EdgeInsets.all(12),
  //     margin: const EdgeInsets.symmetric(horizontal: 4),
  //     decoration: BoxDecoration(
  //       color: AppConstants.surfaceColor,
  //       borderRadius: BorderRadius.circular(8),
  //     ),
      // child: Column(
      //   children: [
      //     Icon(
      //       icon,
      //       size: 20,
      //       color: AppConstants.primaryColor,
      //     ),
      //     const SizedBox(height: 4),
      //     Text(
      //       value,
      //       style: AppTextStyles.bodyTextBold.copyWith(
      //         color: AppConstants.primaryColor,
      //       ),
      //     ),
          // Text(
          //   label,
          //   style: AppTextStyles.labelText.copyWith(
          //     color: AppConstants.lightTextColor,
          //   ),
          //   textAlign: TextAlign.center,
          // ),
      //   ],
      // ),
  // }

  Widget _buildRouteCard(Map<String, dynamic> route, int index) {
    final delayColor = _getDelayColor(route['delayMinutes']);
    final progress = route['completedDeliveries'] / route['totalDeliveries'];
    
    return Container(
      margin: const EdgeInsets.only(bottom: AppDimensions.spacingMedium),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 4,
            blurRadius: 4,
            offset: const Offset(2, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppDimensions.spacingMedium),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header row
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            route['routeName'],
                            style: AppTextStyles.bodyTextBold,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            route['routeId'],
                            style: AppTextStyles.bodyText.copyWith(
                              color: AppConstants.lightTextColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: delayColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${route['delayMinutes']}m late',
                        style: AppTextStyles.labelText.copyWith(
                          color: delayColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: AppDimensions.spacingSmall),
                
                // Driver info
                Row(
                  children: [
                    CircleAvatar(
                      radius: 16,
                      backgroundColor: AppConstants.primaryColor.withOpacity(0.1),
                      child: Icon(
                        Icons.person,
                        size: 16,
                        color: AppConstants.primaryColor,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            route['driverName'],
                            style: AppTextStyles.bodyText.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            route['driverPhone'],
                            style: AppTextStyles.labelText.copyWith(
                              color: AppConstants.lightTextColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // IconButton(
                    //   onPressed: () => _callDriver(route),
                    //   icon: Icon(
                    //     Icons.phone,
                    //     color: AppConstants.primaryColor,
                    //   ),
                    //   style: IconButton.styleFrom(
                    //     backgroundColor: AppConstants.primaryColor.withOpacity(0.1),
                    //   ),
                    // ),
                  ],
                ),
                
                const SizedBox(height: AppDimensions.spacingSmall),
                
                // Progress
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Progress',
                                style: AppTextStyles.labelText.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                '${route['completedDeliveries']}/${route['totalDeliveries']}',
                                style: AppTextStyles.labelText.copyWith(
                                  color: AppConstants.lightTextColor,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          LinearProgressIndicator(
                            value: progress,
                            backgroundColor: AppConstants.surfaceColor,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              progress > 0.7 ? AppConstants.successColor : AppConstants.primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: AppDimensions.spacingMedium),
                
                // Location info
                _buildLocationRow(
                  'Current Location',
                  route['currentLocation'],
                  Icons.location_on,
                  AppConstants.primaryColor,
                ),
                const SizedBox(height: 8),
                _buildLocationRow(
                  'Next Delivery',
                  route['nextDelivery'],
                  Icons.flag,
                  AppConstants.primaryColor,
                ),
                
                const SizedBox(height: AppDimensions.spacingSmall),
                
                // Delay reason
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppConstants.errorColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.info_outline,
                        size: 16,
                        color: AppConstants.lightTextColor,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Delay Reason',
                              style: AppTextStyles.labelText.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              route['reason'],
                              style: AppTextStyles.labelText.copyWith(
                                color: AppConstants.lightTextColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // Action buttons
          Container(
            padding: const EdgeInsets.all(AppDimensions.spacingXSmall),
            decoration: BoxDecoration(
              color: AppConstants.backgroundColor,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(12),
                bottomRight: Radius.circular(12),
              ),
            ),
           
          ),
        ],
      ),
    );
  }

  Widget _buildLocationRow(String label, String location, IconData icon, Color color) {
    return Row(
      children: [
        Icon(
          icon,
          size: 16,
          color: color,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTextStyles.labelText.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                location,
                style: AppTextStyles.labelText.copyWith(
                  color: AppConstants.lightTextColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Color _getDelayColor(int delayMinutes) {
    if (delayMinutes > 60) {
      return AppConstants.errorColor;
    } else if (delayMinutes > 30) {
      return AppConstants.primaryColor;
    } else {
      return AppConstants.secondaryColor;
    }
  }

  int _calculateAverageDelay() {
    if (_lateRoutes.isEmpty) return 0;
    final totalDelay = _lateRoutes.fold<int>(0, (sum, route) => sum + (route['delayMinutes'] as int));
    return (totalDelay / _lateRoutes.length).round();
  }

  int _getTotalDeliveries() {
    return _lateRoutes.fold<int>(0, (sum, route) => sum + (route['totalDeliveries'] as int));
  }

  int _getCompletedDeliveries() {
    return _lateRoutes.fold<int>(0, (sum, route) => sum + (route['completedDeliveries'] as int));
  }

  int _getRemainingDeliveries() {
    return _getTotalDeliveries() - _getCompletedDeliveries();
  }

  void _callDriver(Map<String, dynamic> route) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Call ${route['driverName']}'),
        content: Text(
          'Would you like to call ${route['driverName']} at ${route['driverPhone']}?',
          style: AppTextStyles.bodyText,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Calling ${route['driverName']}...'),
                  backgroundColor: AppConstants.primaryColor,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppConstants.primaryColor,
            ),
            child: const Text('Call'),
          ),
        ],
      ),
    );
  }

  void _trackRoute(Map<String, dynamic> route) {
    showDialog(
      
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Track ${route['routeName']}'),
        content:  Column(
          mainAxisSize:MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
  Text(
    'Real-time tracking for ${route['routeName']}',
    style: AppTextStyles.bodyText.copyWith(
      fontSize: 12,
      color: AppConstants.lightTextColor,
    ),
  ),
  const SizedBox(height: AppDimensions.spacingSmall),
  
  // Removed Container, kept content directly
  Text(
    'Current Status:',
    style: AppTextStyles.labelText.copyWith(
      fontWeight: FontWeight.w600,
    ),
  ),
  Text(
    'Driver is at ${route['currentLocation']}',
    style: AppTextStyles.labelText.copyWith(
      fontSize: 14,
      color: AppConstants.lightTextColor,
    ),
  ),
  const SizedBox(height: AppDimensions.spacingSmall),
  Text(
    'ETA to next delivery:',
    style: AppTextStyles.labelText.copyWith(
      fontWeight: FontWeight.w600,
    ),
  ),
  Text(
    '15 minutes',
    style: AppTextStyles.labelText.copyWith(
      fontSize: 14,
      color: AppConstants.lightTextColor,
    ),
  ),
],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _optimizeRoute(Map<String, dynamic> route) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Optimize ${route['routeName']}'),
        content: Text(
          'This will recalculate the optimal route for remaining deliveries to minimize delays.',
          style: AppTextStyles.bodyText,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Route ${route['routeName']} optimized successfully'),
                  backgroundColor: AppConstants.successColor,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppConstants.primaryColor,
            ),
            child: const Text('Optimize'),
          ),
        ],
      ),
    );
  }
}