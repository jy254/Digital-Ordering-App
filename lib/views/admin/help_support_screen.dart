import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';
import 'package:vag2_app/views/faq/faq_screen.dart';
import 'package:vag2_app/core/responsive_helper.dart';
import 'package:vag2_app/services/navigation_service.dart';


class HelpSupportScreen extends StatefulWidget {
  const HelpSupportScreen({Key? key}) : super(key: key);

  @override
  State<HelpSupportScreen> createState() => _HelpSupportScreenState();
}

class _HelpSupportScreenState extends State<HelpSupportScreen> with TickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _supportEmailController = TextEditingController(text: 'support@vagapp.com');
  final TextEditingController _supportPhoneController = TextEditingController(text: '+60 12-345-6789');
  final TextEditingController _supportHoursController = TextEditingController(text: '9:00 AM - 6:00 PM (Mon-Fri)');
  final TextEditingController _emergencyContactController = TextEditingController(text: '+60 12-999-8888');
  
  // (Your data lists remain the same)
  String _searchQuery = '';
  String _selectedStatusFilter = 'All';
  String _selectedCategoryFilter = 'All';
  String _selectedPriorityFilter = 'All';
  List<Map<String, dynamic>> _filteredMessages = [];
  
  final List<String> _statusFilters = ['All', 'Open', 'In Progress', 'Resolved'];
  final List<String> _categoryFilters = ['All', 'Order', 'Payment', 'Technical', 'General'];
  final List<String> _priorityFilters = ['All', 'Low', 'Medium', 'High', 'Critical'];
  
  final List<Map<String, dynamic>> _userMessages = [
    {
      'id': '1', 'user': 'John Doe', 'email': 'john@example.com', 'subject': 'Order Issue', 'message': 'I have not received my order yet. Can you help?', 'timestamp': DateTime.now().subtract(const Duration(hours: 2)), 'status': 'Open', 'category': 'Order', 'priority': 'High',
    },
    {
      'id': '2', 'user': 'Jane Smith', 'email': 'jane@example.com', 'subject': 'Payment Problem', 'message': 'My payment was charged twice for the same order.', 'timestamp': DateTime.now().subtract(const Duration(hours: 5)), 'status': 'In Progress', 'category': 'Payment', 'priority': 'Medium',
    },
    {
      'id': '3', 'user': 'Mike Johnson', 'email': 'mike@example.com', 'subject': 'App Bug Report', 'message': 'The app crashes when I try to add items to cart.', 'timestamp': DateTime.now().subtract(const Duration(days: 1)), 'status': 'Resolved', 'category': 'Technical', 'priority': 'High',
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _filteredMessages = List.from(_userMessages);
    
    // --- FIX 1: Add the listener using its function name ---
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _tabController.dispose();
    
    // --- FIX 2: Remove the *exact same* listener before disposing ---
    // _searchController.removeListener(_onSearchChanged); 
    _searchController.dispose();
    
    _supportEmailController.dispose();
    _supportPhoneController.dispose();
    _supportHoursController.dispose();
    _emergencyContactController.dispose();
    super.dispose();
  }

  // --- FIX 3: Create a dedicated listener function ---
  void _onSearchChanged() {
    // This safety check is crucial.
    if (!mounted) return;

    // This check prevents unnecessary rebuilds if the text hasn't changed.
    if (_searchQuery == _searchController.text) return;
    
    setState(() {
      _searchQuery = _searchController.text;
      _filteredMessages = _userMessages.where((message) {
        final searchLower = _searchQuery.toLowerCase();
        final matchesSearch = _searchQuery.isEmpty ||
            message['user'].toLowerCase().contains(searchLower) ||
            message['subject'].toLowerCase().contains(searchLower);
        
        final matchesStatus = _selectedStatusFilter == 'All' || message['status'] == _selectedStatusFilter;
        final matchesCategory = _selectedCategoryFilter == 'All' || message['category'] == _selectedCategoryFilter;
        final matchesPriority = _selectedPriorityFilter == 'All' || message['priority'] == _selectedPriorityFilter;
        
        return matchesSearch && matchesStatus && matchesCategory && matchesPriority;
      }).toList();
    });
  }

  // (The rest of your code from build() downwards remains exactly the same)
  // ...
  // ... PASTE THE REST OF YOUR WIDGETS AND METHODS HERE ...
  // ... from "Widget build(BuildContext context) {" all the way to the end.

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.surfaceColor,
      appBar: PlatformAppBar(
        title: 'Help & Support',
        backgroundColor: AppConstants.backgroundColor,
        foregroundColor: AppConstants.textColor,
      ),
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.symmetric(
              horizontal: AppDimensions.spacingSmall,
              vertical: AppDimensions.spacingXSmall,
            ),
            decoration: BoxDecoration(
              color: AppConstants.backgroundColor,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 7,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: TabBar(
              controller: _tabController,
              indicator: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: AppConstants.primaryColor.withOpacity(0.1),
              ),
              dividerColor: Colors.transparent,
              labelColor: AppConstants.primaryColor,
              unselectedLabelColor: AppConstants.lightTextColor,
              labelStyle: AppTextStyles.labelText.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: ResponsiveHelper.getResponsiveFontSize(
                  context,
                  mobile: 14,
                  tablet: 15,
                  desktop: 16,
                ),
              ),
              unselectedLabelStyle: AppTextStyles.labelText.copyWith(
                fontWeight: FontWeight.w500,
              ),
              indicatorSize: TabBarIndicatorSize.tab,
              tabs: const [
                Tab(text: 'User Messages'),
                Tab(text: 'Contact Info'),
              ],
            ),
          ),
          // SizedBox(height: AppDimensions.spacingSmall),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildUserMessagesTab(),
                _buildContactInfoTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserMessagesTab() {
    return Column(
      children: [
        _buildSearchAndFilterBar(),
        Expanded(
          child: _filteredMessages.isEmpty
              ? _buildEmptyState()
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _filteredMessages.length,
                  itemBuilder: (context, index) {
                    return AnimatedListItem(
                      index: index,
                      child: _buildMessageCard(_filteredMessages[index]),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildSearchAndFilterBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(AppDimensions.spacingSmall,AppDimensions.spacingXSmall,AppDimensions.spacingSmall,0),
      color: AppConstants.surfaceColor,
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search messages...',
                prefixIcon: const Icon(Icons.search, size: 20),
                filled: true,
                isDense: true,
                fillColor:AppConstants.backgroundColor,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: Colors.grey[200]!, width: 1),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: AppConstants.primaryColor, width: 1.5),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          IconButton(
            icon: const Icon(Icons.filter_list_rounded),
            onPressed: _showFilterBottomSheet,
            style: IconButton.styleFrom(
              iconSize: 31,
              backgroundColor: AppConstants.backgroundColor,
              side: BorderSide(color: Colors.grey[200]!),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            tooltip: 'Filter Messages',
          ),
        ],
      ),
    );
  }
  
  void _showFilterBottomSheet() {
    String tempStatus = _selectedStatusFilter;
    String tempCategory = _selectedCategoryFilter;
    String tempPriority = _selectedPriorityFilter;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                top: AppDimensions.spacingSmall, left: AppDimensions.spacingSmall, right: AppDimensions.spacingSmall, 
                bottom: MediaQuery.of(context).viewInsets.bottom + 20
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Filter Messages', style: AppTextStyles.heading2),
                  const Divider(height: 24, thickness: 0.5),
                  _buildBottomSheetFilterSection('Status', _statusFilters, tempStatus, (value) {
                    setModalState(() => tempStatus = value);
                  }),
                  const SizedBox(height: 16),
                  _buildBottomSheetFilterSection('Category', _categoryFilters, tempCategory, (value) {
                    setModalState(() => tempCategory = value);
                  }),
                  const SizedBox(height: 16),
                  _buildBottomSheetFilterSection('Priority', _priorityFilters, tempPriority, (value) {
                    setModalState(() => tempPriority = value);
                  }),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: TextButton(
                          onPressed: () {
                            setModalState(() {
                              tempStatus = 'All';
                              tempCategory = 'All';
                              tempPriority = 'All';
                            });
                          },
                          child: const Text('Clear All'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            setState(() {
                              _selectedStatusFilter = tempStatus;
                              _selectedCategoryFilter = tempCategory;
                              _selectedPriorityFilter = tempPriority;
                              // This will call the listener which in turn calls _filterMessages
                            });
                            Navigator.pop(context);
                          },
                          child: const Text('Apply Filters'),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            );
          },
        );
      },
    );
  }
  
  Widget _buildBottomSheetFilterSection(String title, List<String> filters, String selectedValue, Function(String) onSelect) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles.labelText),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8.0,
          runSpacing: 8.0,
          children: filters.map((filter) {
            final isSelected = selectedValue == filter;
            return ChoiceChip(
              label: Text(filter),
              selected: isSelected,
              onSelected: (selected) {
                if(selected) onSelect(filter);
              },
              selectedColor: AppConstants.primaryColor.withOpacity(0.1),
              checkmarkColor: AppConstants.primaryColor,
              side: BorderSide(color: isSelected ? AppConstants.primaryColor : Colors.grey[300]!),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off_rounded, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 16),
          Text('No Messages Found', style: AppTextStyles.heading2.copyWith(color: Colors.grey[500])),
          const SizedBox(height: 8),
          Text(
            'Try adjusting your search or filter criteria.',
            style: AppTextStyles.bodyText.copyWith(color: Colors.grey[500]),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageCard(Map<String, dynamic> message) {
    final statusColor = _getColorForStatus(message['status']);
    final priorityColor = _getColorForPriority(message['priority']);

    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shadowColor: Colors.black.withOpacity(0.05),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    message['subject'],
                    style: AppTextStyles.subheading.copyWith(fontWeight: FontWeight.w500),
                  ),
                ),
                const SizedBox(width: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    _buildTag(message['status'], statusColor),
                    const SizedBox(width: 4),
                    _buildTag(message['priority'], priorityColor),
                  ],
                ),
              ],
            ),
            const Divider(height: 24, thickness: 0.1),
            _buildMetaInfoRow(Icons.person_outline, '${message['user']} (${message['email']})'),
            const SizedBox(height: 8),
            _buildMetaInfoRow(Icons.folder_open_outlined, message['category']),
            const SizedBox(height: 16),
            Text(
              message['message'],
              style: AppTextStyles.bodyText.copyWith(color: AppConstants.lightTextColor),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.access_time_rounded, size: 16, color: AppConstants.lightTextColor),
                const SizedBox(width: 6),
                Text(_formatTimestamp(message['timestamp']), style: AppTextStyles.bodyText.copyWith(fontSize: 12, color: AppConstants.lightTextColor)),
                const Spacer(),
               OutlinedButton(
                  onPressed: () => _viewMessageDetails(message),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(
                      color: Colors.grey[200]!,
                      width: 1,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 21, vertical: 12),
                  ),
                  child: const Text('Details'),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () => _replyToMessage(message),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppConstants.primaryColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('Reply'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  
  Color _getColorForStatus(String status) {
    switch (status) {
      case 'Open': return Colors.red;
      case 'In Progress': return Colors.orange;
      case 'Resolved': return Colors.green;
      default: return Colors.grey;
    }
  }

  Color _getColorForPriority(String priority) {
    switch (priority) {
      case 'Critical': return Colors.red.shade800;
      case 'High': return Colors.orange.shade800;
      case 'Medium': return Colors.blue.shade800;
      case 'Low': return Colors.green.shade800;
      default: return Colors.grey.shade800;
    }
  }
  
  Widget _buildTag(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold),
      ),
    );
  }
  
  Widget _buildMetaInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 14, color: AppConstants.primaryColor),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: AppTextStyles.bodyText.copyWith(color: AppConstants.textColor,fontSize: 12),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
  
  Widget _buildContactInfoTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Card(
            color: Colors.white,
            elevation: 2,
            shadowColor: Colors.black.withOpacity(0.05),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: _buildSection('Support Contact Information', [
              const SizedBox(height: 1),
              _buildEditableField('Support Email', _supportEmailController, Icons.email_rounded),
              _buildEditableField('Support Phone', _supportPhoneController, Icons.phone_rounded),
              _buildEditableField('Support Hours', _supportHoursController, Icons.schedule_rounded),
              _buildEditableField('Emergency Contact', _emergencyContactController, Icons.emergency_rounded),
            ]),
          ),
          const SizedBox(height:AppDimensions.spacingSmall),
          Card(
            
            color: Colors.white,
            elevation: 2,
            shadowColor: Colors.black.withOpacity(0.05),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: _buildSection('Quick Actions', [
              _buildActionTile('Update FAQ', 'Manage frequently asked questions', Icons.quiz_rounded, () => _updateFAQ()),
            ]),
          ),
          const SizedBox(height:AppDimensions.spacingSmall),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _saveContactInfo,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Save Contact Information'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
    return Padding(
      padding: const EdgeInsets.all(AppDimensions.spacingSmall),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.subheading.copyWith(fontWeight: FontWeight.w500)),
          const Divider(height: 24),
          ...children.map((child) => Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: child,
          )).toList(),
        ],
      ),
    );
  }
  
  void _replyToMessage(Map<String, dynamic> message) {
    final TextEditingController replyController = TextEditingController();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Reply to: ${message['subject']}'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('To: ${message['user']} (${message['email']})'),
              const SizedBox(height: 16),
              TextField(
                controller: replyController,
                maxLines: 5,
                decoration: const InputDecoration(
                  hintText: 'Type your reply...',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (replyController.text.isNotEmpty) {
                setState(() {
                  final originalMessage = _userMessages.firstWhere((m) => m['id'] == message['id']);
                  if (originalMessage['status'] == 'Open') {
                    originalMessage['status'] = 'In Progress';
                  }
                  // This will call the listener which will in turn call _filterMessages
                });
                
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Reply sent to ${message['user']}')),
                );
                Navigator.pop(context);
              }
            },
            child: const Text('Send Reply'),
          ),
        ],
      ),
    ).whenComplete(() {
      // Use whenComplete instead of then to ensure disposal happens after dialog is fully closed
      WidgetsBinding.instance.addPostFrameCallback((_) {
        replyController.dispose();
      });
    });
  }
  
  Widget _buildEditableField(String label, TextEditingController controller, IconData icon) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: AppConstants.primaryColor),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppConstants.primaryColor, width: 2),
        ),
      ),
    );
  }

  Widget _buildActionTile(String title, String subtitle, IconData icon, VoidCallback onTap) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppConstants.primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: AppConstants.primaryColor),
      ),
      title: Text(title, style: AppTextStyles.labelText),
      subtitle: Text(subtitle, style: AppTextStyles.bodyText.copyWith(color: AppConstants.lightTextColor)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }

  void _viewMessageDetails(Map<String, dynamic> message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(message['subject']),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('From: ${message['user']} (${message['email']})'),
              const SizedBox(height: 8),
              Text('Time: ${_formatTimestamp(message['timestamp'])}'),
              const SizedBox(height: 16),
              Text(message['message']),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close')),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _replyToMessage(message);
            },
            child: const Text('Reply'),
          ),
        ],
      ),
    );
  }

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);
    
    if (difference.inDays > 0) {
      return '${difference.inDays} day${difference.inDays > 1 ? 's' : ''} ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hour${difference.inHours > 1 ? 's' : ''} ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minute${difference.inMinutes > 1 ? 's' : ''} ago';
    } else {
      return 'Just now';
    }
  }

  void _saveContactInfo() {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Contact information saved successfully!')));
  }

  void _updateFAQ() {
    Navigator.pushNamed(
      context,
      AppRoutes.faq,
      arguments: {'isAdminEditing': true},
    );
  }
}

class AnimatedListItem extends StatefulWidget {
  final Widget child;
  final int index;

  const AnimatedListItem({super.key, required this.child, required this.index});

  @override
  State<AnimatedListItem> createState() => _AnimatedListItemState();
}

class _AnimatedListItemState extends State<AnimatedListItem> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(
          (widget.index % 10) * 0.1,
          1.0,
          curve: Curves.easeOut,
        ),
      ),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _animation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.2),
          end: Offset.zero,
        ).animate(_animation),
        child: widget.child,
      ),
    );
  }
}