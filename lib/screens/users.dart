import 'package:flutter/material.dart';
import 'package:heroicons/heroicons.dart';
import '../core/theme/app_theme.dart';
import '../widgets/main_layout.dart';
import 'user_detail_screen.dart';

class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  String selectedSort = 'Active Users';
  
  final List<Map<String, dynamic>> users = [
    {
      'deviceId': 'MSIS-5X5XX',
      'name': 'Precious Otoibhii',
      'email': 'preciousotoibhii@gmail.com',
      'phone': '+234 816 867 1927',
      'address': 'No 8, Ose street...',
      'status': 'Restrict',
      'verified': false,
    },
    {
      'deviceId': 'MSIS-5X5XX',
      'name': 'Precious Otoibhii',
      'email': 'preciousotoibhii@gmail.com',
      'phone': '+234 816 867 1927',
      'address': 'No 8, Ose street...',
      'status': 'Active',
      'verified': false,
    },
    {
      'deviceId': 'MSIS-5X5XX',
      'name': 'Precious Otoibhii',
      'email': 'preciousotoibhii@gmail.com',
      'phone': '+234 816 867 1927',
      'address': 'No 8, Ose street...',
      'status': 'Verified',
      'verified': true,
    },
    {
      'deviceId': 'MSIS-5X5XX',
      'name': 'Precious Otoibhii',
      'email': 'preciousotoibhii@gmail.com',
      'phone': '+234 816 867 1927',
      'address': 'No 8, Ose street...',
      'status': 'Verified',
      'verified': true,
    },
    {
      'deviceId': 'MSIS-5X5XX',
      'name': 'Precious Otoibhii',
      'email': 'preciousotoibhii@gmail.com',
      'phone': '+234 816 867 1927',
      'address': 'No 8, Ose street...',
      'status': 'Unverified',
      'verified': false,
    },
    {
      'deviceId': 'MSIS-5X5XX',
      'name': 'Precious Otoibhii',
      'email': 'preciousotoibhii@gmail.com',
      'phone': '+234 816 867 1927',
      'address': 'No 8, Ose street...',
      'status': 'Unverified',
      'verified': false,
    },
    {
      'deviceId': 'MSIS-5X5XX',
      'name': 'Precious Otoibhii',
      'email': 'preciousotoibhii@gmail.com',
      'phone': '+234 816 867 1927',
      'address': 'No 8, Ose street...',
      'status': 'Unverified',
      'verified': false,
    },
    {
      'deviceId': 'MSIS-5X5XX',
      'name': 'Precious Otoibhii',
      'email': 'preciousotoibhii@gmail.com',
      'phone': '+234 816 867 1927',
      'address': 'No 8, Ose street...',
      'status': 'Unverified',
      'verified': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ResponsiveMainLayout(
      title: 'Users',
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Controls Section
            _buildControlsSection(),
            const SizedBox(height: 24),
            
            // Users Table
            Expanded(
              child: _buildUsersTable(),
            ),
            
            // Pagination
            _buildPagination(),
          ],
        ),
      ),
    );
  }

  Widget _buildControlsSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Sort by dropdown
        Row(
          children: [
            const Text(
              'Sort by:',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppTheme.textSecondary,
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFFD1D5DB)),
                borderRadius: BorderRadius.circular(6),
              ),
              child: DropdownButton<String>(
                value: selectedSort,
                underline: const SizedBox(),
                icon: const HeroIcon(HeroIcons.chevronDown, size: 16),
                items: [
                  'Active Users',
                  'All Users',
                  'Verified Users',
                  'Unverified Users',
                ].map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(
                      value,
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    selectedSort = newValue!;
                  });
                },
              ),
            ),
          ],
        ),
        
        // Export CSV button
        OutlinedButton.icon(
          onPressed: () {},
          icon: const HeroIcon(HeroIcons.documentArrowDown, size: 16),
          label: const Text('Export CSV'),
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            side: const BorderSide(color: Color(0xFFD1D5DB)),
          ),
        ),
      ],
    );
  }

  Widget _buildUsersTable() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        children: [
          // Table Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: const BoxDecoration(
              color: Color(0xFFFAFAFA),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
            ),
            child: Row(
              children: [
                // Checkbox
                Checkbox(
                  value: false,
                  onChanged: (value) {},
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                const SizedBox(width: 16),
                
                // Headers
                const Expanded(
                  flex: 2,
                  child: Text(
                    'Device ID',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF6A6B6C),
                    ),
                  ),
                ),
                const Expanded(
                  flex: 2,
                  child: Text(
                    'Name',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF6A6B6C),
                    ),
                  ),
                ),
                const Expanded(
                  flex: 3,
                  child: Text(
                    'Email Address',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF6A6B6C),
                    ),
                  ),
                ),
                const Expanded(
                  flex: 2,
                  child: Text(
                    'Phone Number',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF6A6B6C),
                    ),
                  ),
                ),
                const Expanded(
                  flex: 2,
                  child: Text(
                    'Address',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF6A6B6C),
                    ),
                  ),
                ),
                const Expanded(
                  flex: 2,
                  child: Text(
                    'Status',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF6A6B6C),
                    ),
                  ),
                ),
                const SizedBox(width: 40), // Actions column
              ],
            ),
          ),
          
          // Table Rows
          Expanded(
            child: ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                return _buildUserRow(users[index], index);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserRow(Map<String, dynamic> user, int index) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: const Color(0xFFE5E7EB).withOpacity(0.5),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          // Checkbox
          Checkbox(
            value: false,
            onChanged: (value) {},
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          const SizedBox(width: 16),
          
          // Device ID
          Expanded(
            flex: 2,
            child: Text(
              user['deviceId'],
              style: const TextStyle(
                fontSize: 14,
                color: AppTheme.textPrimary,
              ),
            ),
          ),
          
          // Name
          Expanded(
            flex: 2,
            child: Text(
              user['name'],
              style: const TextStyle(
                fontSize: 14,
                color: AppTheme.textPrimary,
              ),
            ),
          ),
          
          // Email
          Expanded(
            flex: 3,
            child: Text(
              user['email'],
              style: const TextStyle(
                fontSize: 14,
                color: AppTheme.textPrimary,
              ),
            ),
          ),
          
          // Phone
          Expanded(
            flex: 2,
            child: Text(
              user['phone'],
              style: const TextStyle(
                fontSize: 14,
                color: AppTheme.textPrimary,
              ),
            ),
          ),
          
          // Address
          Expanded(
            flex: 2,
            child: Text(
              user['address'],
              style: const TextStyle(
                fontSize: 14,
                color: AppTheme.textPrimary,
              ),
            ),
          ),
          
          // Status
          Expanded(
            flex: 2,
            child: _buildStatusBadge(user['status'], user['verified']),
          ),
          
          // Actions
          SizedBox(
            width: 40,
            child: PopupMenuButton<String>(
              icon: const HeroIcon(HeroIcons.ellipsisVertical, size: 16),
              onSelected: (value) {
                _handleUserAction(value, user);
              },
              itemBuilder: (context) {
                if (user['status'] == 'Restrict') {
                  return [
                    const PopupMenuItem(
                      value: 'block',
                      child: Text('Block'),
                    ),
                    const PopupMenuItem(
                      value: 'delete',
                      child: Text('Delete Account'),
                    ),
                  ];
                } else {
                  return [
                    const PopupMenuItem(
                      value: 'view',
                      child: Text('View Details'),
                    ),
                    const PopupMenuItem(
                      value: 'edit',
                      child: Text('Edit'),
                    ),
                  ];
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String status, bool verified) {
    Color backgroundColor;
    Color textColor;
    String displayText = status;
    
    switch (status) {
      case 'Verified':
        backgroundColor = const Color(0xFFDCFCE7);
        textColor = const Color(0xFF16A34A);
        break;
      case 'Unverified':
        backgroundColor = const Color(0xFFFEF3C7);
        textColor = const Color(0xFFD97706);
        break;
      case 'Restrict':
        backgroundColor = const Color(0xFFFEE2E2);
        textColor = const Color(0xFFDC2626);
        break;
      default:
        backgroundColor = const Color(0xFFF3F4F6);
        textColor = const Color(0xFF6B7280);
    }
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        displayText,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: textColor,
        ),
      ),
    );
  }

  Widget _buildPagination() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Show result dropdown
          Row(
            children: [
              const Text(
                'Show result:',
                style: TextStyle(
                  fontSize: 14,
                  color: AppTheme.textSecondary,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFFD1D5DB)),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: DropdownButton<int>(
                  value: 2,
                  underline: const SizedBox(),
                  icon: const HeroIcon(HeroIcons.chevronDown, size: 12),
                  items: [2, 5, 10, 20, 50].map((int value) {
                    return DropdownMenuItem<int>(
                      value: value,
                      child: Text(
                        value.toString(),
                        style: const TextStyle(fontSize: 14),
                      ),
                    );
                  }).toList(),
                  onChanged: (int? newValue) {},
                ),
              ),
            ],
          ),
          
          // Pagination controls
          Row(
            children: [
              IconButton(
                onPressed: () {},
                icon: const HeroIcon(HeroIcons.chevronLeft, size: 16),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: Color(0xFFD1D5DB)),
                ),
              ),
              const SizedBox(width: 8),
              
              // Page numbers
              ...List.generate(5, (index) {
                final pageNumber = index + 1;
                final isActive = pageNumber == 1;
                
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  child: TextButton(
                    onPressed: () {},
                    style: TextButton.styleFrom(
                      backgroundColor: isActive ? AppTheme.primaryColor : Colors.white,
                      foregroundColor: isActive ? Colors.white : AppTheme.textSecondary,
                      side: const BorderSide(color: Color(0xFFD1D5DB)),
                      minimumSize: const Size(32, 32),
                      padding: EdgeInsets.zero,
                    ),
                    child: Text(
                      pageNumber.toString(),
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                );
              }),
              
              const SizedBox(width: 8),
              const Text('...', style: TextStyle(color: AppTheme.textSecondary)),
              const SizedBox(width: 8),
              
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: AppTheme.textSecondary,
                  side: const BorderSide(color: Color(0xFFD1D5DB)),
                  minimumSize: const Size(32, 32),
                  padding: EdgeInsets.zero,
                ),
                child: const Text('20', style: TextStyle(fontSize: 14)),
              ),
              
              const SizedBox(width: 8),
              IconButton(
                onPressed: () {},
                icon: const HeroIcon(HeroIcons.chevronRight, size: 16),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: Color(0xFFD1D5DB)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _handleUserAction(String action, Map<String, dynamic> user) {
    switch (action) {
      case 'view':
        // Navigate to user details
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => UserDetailScreen(user: user),
          ),
        );
        break;
      case 'edit':
        // Show edit dialog
        _showEditDialog(user);
        break;
      case 'block':
        // Block user
        _showBlockDialog(user);
        break;
      case 'delete':
        // Delete user account
        _showDeleteDialog(user);
        break;
    }
  }

  void _showEditDialog(Map<String, dynamic> user) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit User'),
        content: const Text('Edit user functionality would be implemented here.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showBlockDialog(Map<String, dynamic> user) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Block User'),
        content: Text('Are you sure you want to block ${user['name']}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Block'),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(Map<String, dynamic> user) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete User'),
        content: Text('Are you sure you want to delete ${user['name']}? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}