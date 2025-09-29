 import 'package:flutter/material.dart';
 import 'package:go_router/go_router.dart';
 import '../core/theme/app_theme.dart';
 import '../screens/user_detail_screen.dart';
 import 'app_sidebar.dart';
 import 'notifications_dropdown.dart';

class MainLayout extends StatefulWidget {
  final Widget child;
  final String? title;

  const MainLayout({
    super.key,
    required this.child,
    this.title,
  });

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  bool _showNotifications = false;
  final GlobalKey _notificationButtonKey = GlobalKey();

  String _getCurrentRoute(BuildContext context) {
    try {
      return GoRouterState.of(context).uri.path;
    } catch (e) {
      // Fallback when not in GoRouter context (e.g., MaterialPageRoute)
      // Check if we're in a UserDetailScreen and use its source route
      final widget = context.widget;
      if (widget is UserDetailScreen) {
        return widget.sourceRoute;
      }
      return '/analytics'; // Default fallback
    }
  }

  @override
  Widget build(BuildContext context) {
    // Safely get current route, fallback to empty string if not in GoRouter context
    final currentRoute = _getCurrentRoute(context);

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: Stack(
        children: [
          Row(
            children: [
              // Sidebar
              AppSidebar(currentRoute: currentRoute),

              // Main Content
              Expanded(
                child: Column(
                  children: [
                    // Top Bar
                    Container(
                      height: 64,
                      decoration: const BoxDecoration(
                        color: AppTheme.surfaceColor,
                        border: Border(
                          bottom: BorderSide(
                            color: AppTheme.borderColor,
                            width: 1,
                          ),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                        child: Row(
                          children: [
                            if (widget.title != null) ...[
                              Text(
                                widget.title!,
                                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: AppTheme.textPrimary,
                                ),
                              ),
                              const Spacer(),
                            ] else
                              const Spacer(),

                            // Notification Bell
                            IconButton(
                              key: _notificationButtonKey,
                              onPressed: () {
                                setState(() {
                                  _showNotifications = !_showNotifications;
                                });
                              },
                              icon: const Icon(Icons.notifications_outlined),
                              tooltip: 'Notifications',
                            ),

                            // Search
                            IconButton(
                              onPressed: () {
                                // Handle search
                              },
                              icon: const Icon(Icons.search),
                              tooltip: 'Search',
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Page Content
                    Expanded(
                      child: widget.child,
                    ),
                  ],
                ),
              ),
            ],
          ),

          // Notifications Dropdown
          if (_showNotifications)
            Positioned(
              top: 74, // Position below the top bar
              right: 20, // Align with the notification button
              child: Material(
                elevation: 8,
                borderRadius: BorderRadius.circular(8),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: 375,
                    maxHeight: MediaQuery.of(context).size.height - 100, // Leave some margin
                  ),
                  child: const NotificationsDropdown(),
                ),
              ),
            ),

          // Overlay to close dropdown when clicking outside
          if (_showNotifications)
            Positioned.fill(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _showNotifications = false;
                  });
                },
                child: Container(
                  color: Colors.transparent,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class ResponsiveMainLayout extends StatelessWidget {
  final Widget child;
  final String? title;

  const ResponsiveMainLayout({
    super.key,
    required this.child,
    this.title,
  });

  String _getCurrentRoute(BuildContext context) {
    try {
      return GoRouterState.of(context).uri.path;
    } catch (e) {
      // Fallback when not in GoRouter context (e.g., MaterialPageRoute)
      // Check if we're in a UserDetailScreen and use its source route
      final widget = context.widget;
      if (widget is UserDetailScreen) {
        return widget.sourceRoute;
      }
      return '/analytics'; // Default fallback
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;
    
    if (isMobile) {
      return _buildMobileLayout(context);
    } else {
      return MainLayout(
        title: title,
        child: child,
      );
    }
  }

  Widget _buildMobileLayout(BuildContext context) {
    // Safely get current route, fallback to empty string if not in GoRouter context
    final currentRoute = _getCurrentRoute(context);

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: title != null ? Text(title!) : null,
        backgroundColor: AppTheme.surfaceColor,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {
              // Handle notifications
            },
            icon: const Icon(Icons.notifications_outlined),
          ),
          IconButton(
            onPressed: () {
              // Handle search
            },
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      drawer: Drawer(
        child: AppSidebar(currentRoute: currentRoute),
      ),
      body: child,
    );
  }
}