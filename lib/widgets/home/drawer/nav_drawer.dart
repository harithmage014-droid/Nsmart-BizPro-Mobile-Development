import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_bloc.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_state.dart';
import 'package:nsmart_dashboard/screens/settings/settings_screen.dart';
import 'dart:ui';
import 'custom_drawer_header.dart';
import 'drawer_menu_item.dart';

class NavDrawer extends StatelessWidget {
  final Function(String) onItemTap;

  const NavDrawer({
    Key? key,
    required this.onItemTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Use BlocBuilder to listen to theme changes
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, state) {
        final theme = state.currentTheme;
        
        return Drawer(
          child: Container(
            decoration: BoxDecoration(
              // Light theme: White background | Dark theme: Gradient
              color: theme.isDark ? null : Colors.white,
              gradient: theme.isDark ? theme.drawerGradient : null,
            ),
            child: Stack(
              children: [
                // Animated gradient overlay for depth (only on dark themes)
                if (theme.isDark)
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          center: Alignment.topLeft,
                          radius: 1.5,
                          colors: [
                            theme.lightPurple.withOpacity(0.15),
                            Colors.transparent,
                            theme.darkPurple.withOpacity(0.3),
                          ],
                        ),
                      ),
                    ),
                  ),
                
                // Main content
                SafeArea(
                  child: Column(
                    children: [
                      const CustomDrawerHeader(),
                      
                      // Glassmorphic divider
                      Container(
                        height: 1,
                        margin: const EdgeInsets.symmetric(horizontal: 20),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: theme.isDark
                                ? [
                                    Colors.transparent,
                                    Colors.white.withOpacity(0.3),
                                    Colors.transparent,
                                  ]
                                : [
                                    Colors.transparent,
                                    Colors.grey.withOpacity(0.3),
                                    Colors.transparent,
                                  ],
                          ),
                          boxShadow: theme.isDark
                              ? [
                                  BoxShadow(
                                    color: Colors.white.withOpacity(0.1),
                                    blurRadius: 4,
                                    offset: const Offset(0, 1),
                                  ),
                                ]
                              : null,
                        ),
                      ),
                      
                      const SizedBox(height: 16),
                      
                      // Menu items with enhanced 3D
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Column(
                            children: [
                              DrawerMenuItem(
                                icon: Icons.home_rounded,
                                title: 'Home',
                                badge: 0,
                                onTap: () => onItemTap('home'),
                              ),
                              const SizedBox(height: 8),
                              DrawerMenuItem(
                                icon: Icons.business_center_rounded,
                                title: 'My Business',
                                badge: 0,
                                onTap: () => onItemTap('business'),
                              ),
                              const SizedBox(height: 8),
                              DrawerMenuItem(
                                icon: Icons.account_circle_rounded,
                                title: 'My Account',
                                badge: 0,
                                onTap: () => onItemTap('account'),
                              ),
                              const SizedBox(height: 8),
                              DrawerMenuItem(
                                icon: Icons.notifications_rounded,
                                title: 'Notifications',
                                badge: 892,
                                onTap: () => onItemTap('notifications'),
                              ),
                              const SizedBox(height: 8),
                              DrawerMenuItem(
                                icon: Icons.settings_rounded,
                                title: 'Settings',
                                badge: 0,
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) => const SettingsScreen()),
                                  );
                                },
                              ),

                              const SizedBox(height: 20),
                              
                              // Glassmorphic divider
                              Container(
                                height: 1,
                                margin: const EdgeInsets.symmetric(horizontal: 8),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: theme.isDark
                                        ? [
                                            Colors.transparent,
                                            Colors.white.withOpacity(0.2),
                                            Colors.transparent,
                                          ]
                                        : [
                                            Colors.transparent,
                                            Colors.grey.withOpacity(0.2),
                                            Colors.transparent,
                                          ],
                                  ),
                                ),
                              ),
                              
                              const SizedBox(height: 20),
                              
                              DrawerMenuItem(
                                icon: Icons.logout_rounded,
                                title: 'Logout',
                                badge: 0,
                                isLogout: true,
                                onTap: () => onItemTap('logout'),
                              ),
                            ],
                          ),
                        ),
                      ),
                      
                      // Enhanced version container with theme colors
                      Container(
                        margin: const EdgeInsets.all(20),
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                        decoration: BoxDecoration(
                          color: theme.isDark ? null : Colors.grey.shade100,
                          gradient: theme.isDark
                              ? LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    Colors.white.withOpacity(0.15),
                                    Colors.white.withOpacity(0.05),
                                  ],
                                )
                              : null,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: theme.isDark
                                ? Colors.white.withOpacity(0.25)
                                : Colors.grey.withOpacity(0.3),
                            width: 1.5,
                          ),
                          boxShadow: theme.isDark
                              ? [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.2),
                                    blurRadius: 15,
                                    offset: const Offset(0, 8),
                                  ),
                                  BoxShadow(
                                    color: Colors.white.withOpacity(0.05),
                                    blurRadius: 10,
                                    offset: const Offset(-4, -4),
                                  ),
                                  BoxShadow(
                                    color: theme.lightPurple.withOpacity(0.2),
                                    blurRadius: 20,
                                    offset: const Offset(0, 10),
                                  ),
                                ]
                              : [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.05),
                                    blurRadius: 8,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.info_outline_rounded,
                              color: theme.isDark
                                  ? Colors.white.withOpacity(0.7)
                                  : theme.mediumPurple.withOpacity(0.7),
                              size: 16,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'v 2.3362',
                              style: TextStyle(
                                color: theme.isDark
                                    ? Colors.white.withOpacity(0.9)
                                    : theme.mediumPurple,
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.5,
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
        );
      },
    );
  }
}