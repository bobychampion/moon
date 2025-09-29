import 'package:flutter/material.dart';
import 'package:heroicons/heroicons.dart';
import '../core/theme/app_theme.dart';

class NotificationsDropdown extends StatefulWidget {
  const NotificationsDropdown({super.key});

  @override
  State<NotificationsDropdown> createState() => _NotificationsDropdownState();
}

class _NotificationsDropdownState extends State<NotificationsDropdown> {
  final List<Map<String, dynamic>> notifications = [
    {
      'id': '1',
      'type': 'alarm',
      'title': 'Inverter failure',
      'message': 'MSIS-5X5XX is experiencing reduced performance, indicating a potential system failure. Immediate maintenance is recommended to prevent a complete system outage',
      'date': '19 Dec, 2022',
      'time': '20:52 AM',
      'icon': HeroIcons.exclamationTriangle,
      'iconColor': const Color(0xFFFF1A3B),
      'backgroundColor': const Color(0xFFFF1A3B).withOpacity(0.08),
      'isRead': false,
    },
    {
      'id': '2',
      'type': 'maintenance',
      'title': 'Maintenance Alert',
      'message': 'Maintenance is scheduled for MSIS-5X5XX on July 30th, 2024 at 9:00am. Please ensure the maintenance team is prepared and all necessary resources are allocated.',
      'date': '19 Dec, 2022',
      'time': '20:52 AM',
      'icon': HeroIcons.wrenchScrewdriver,
      'iconColor': const Color(0xFF316AE7),
      'backgroundColor': const Color(0xFF316AE7).withOpacity(0.08),
      'isRead': false,
    },
    {
      'id': '3',
      'type': 'success',
      'title': 'Password Changed Successfully',
      'message': 'Your password has been successfully changed. If this wasn\'t you, please contact support immediately.',
      'date': '19 Dec, 2022',
      'time': '20:52 AM',
      'icon': HeroIcons.lockClosed,
      'iconColor': const Color(0xFF1BAC4B),
      'backgroundColor': const Color(0xFF1BAC4B).withOpacity(0.08),
      'isRead': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 375,
      height: 522,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 24,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(20),
            child: const Text(
              'Notifications',
              style: TextStyle(
                fontFamily: 'Product Sans',
                fontSize: 16,
                fontWeight: FontWeight.w400,
                height: 1.5,
                letterSpacing: -0.01,
                color: Color(0xFF0B0B0E),
              ),
            ),
          ),

          // Notifications List
          Expanded(
            child: ListView.builder(
              itemCount: notifications.length,
              itemBuilder: (context, index) {
                final notification = notifications[index];
                return _buildNotificationItem(notification);
              },
            ),
          ),

          // Bottom Actions
          Container(
            height: 42,
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: Color(0xFFE1E1E1),
                  width: 1,
                ),
              ),
            ),
            child: Row(
              children: [
                // Mark as Read Button
                Expanded(
                  child: TextButton.icon(
                    onPressed: () {
                      // Handle mark as read
                    },
                    icon: const HeroIcon(
                      HeroIcons.checkCircle,
                      size: 16,
                      color: Color(0xFF316AE7),
                    ),
                    label: const Text(
                      'Mark as Read',
                      style: TextStyle(
                        fontFamily: 'Product Sans',
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        height: 1.5,
                        letterSpacing: -0.01,
                        color: Color(0xFF316AE7),
                      ),
                    ),
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(80),
                      ),
                    ),
                  ),
                ),

                // View All Button
                Expanded(
                  child: TextButton(
                    onPressed: () {
                      // Handle view all
                    },
                    child: const Text(
                      'View All',
                      style: TextStyle(
                        fontFamily: 'Product Sans',
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        height: 1.5,
                        letterSpacing: -0.01,
                        color: Color(0xFF316AE7),
                      ),
                    ),
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(80),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationItem(Map<String, dynamic> notification) {
    final isRead = notification['isRead'] as bool;
    final backgroundColor = isRead ? const Color(0xFFFAFAFA) : Colors.white;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: backgroundColor,
        border: const Border(
          bottom: BorderSide(
            color: Color(0xFFE1E1E1),
            width: 1,
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon Container
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: notification['backgroundColor'] as Color,
              borderRadius: BorderRadius.circular(100),
            ),
            child: Center(
              child: HeroIcon(
                notification['icon'] as HeroIcons,
                size: 20,
                color: notification['iconColor'] as Color,
              ),
            ),
          ),

          const SizedBox(width: 8),

          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title and Status Indicator
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        notification['title'] as String,
                        style: const TextStyle(
                          fontFamily: 'Product Sans',
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          height: 1.57,
                          letterSpacing: -0.01,
                          color: Color(0xFF0B0B0E),
                        ),
                      ),
                    ),
                    if (!isRead)
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Color(0xFF0485E8),
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),

                const SizedBox(height: 4),

                // Message
                Text(
                  notification['message'] as String,
                  style: const TextStyle(
                    fontFamily: 'Product Sans',
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    height: 1.5,
                    color: Color(0xFF555656),
                  ),
                ),

                const SizedBox(height: 4),

                // Date and Time
                Row(
                  children: [
                    Text(
                      notification['date'] as String,
                      style: const TextStyle(
                        fontFamily: 'Product Sans',
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        height: 1.5,
                        color: Color(0xFF6A6B6C),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      '|',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        height: 1.5,
                        color: Color(0xFF6A6B6C),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      notification['time'] as String,
                      style: const TextStyle(
                        fontFamily: 'Product Sans',
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        height: 1.5,
                        color: Color(0xFF6A6B6C),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}