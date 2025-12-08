import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_bloc.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_state.dart';
import 'package:nsmart_dashboard/widgets/home/bottom_nav/bottom_navigation.dart';
import '../widgets/home/app_bar/custom_app_bar.dart';
import '../widgets/home/bulletin/bulletin_section.dart';
import '../widgets/home/shortcuts/shortcuts_grid.dart';
import '../widgets/home/drawer/nav_drawer.dart';
import 'work_order/work_order_screen.dart';
import 'settings/settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedBottomNavIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  void _handleShortcutTap(String shortcut) {
    switch (shortcut) {
      case 'workorder':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const WorkOrderScreen()),
        );
        break;
      case 'calendar':
        _showComingSoon('Calendar');
        break;
      case 'dashboard':
        _showComingSoon('Dashboard');
        break;
      case 'estimates':
        _showComingSoon('Estimates');
        break;
      case 'timeclock':
        _showComingSoon('Time Clock');
        break;
      case 'customers':
        _showComingSoon('Customers');
        break;
      case 'routeplanner':
        _showComingSoon('Route Planner');
        break;
      case 'more':
        _showComingSoon('More Options');
        break;
    }
  }

  void _handleDrawerItemTap(String route) {
    // Close the drawer first
    Navigator.pop(context);
    
    switch (route) {
      case 'logout':
        _showLogoutDialog();
        break;
      case 'notifications':
        _showComingSoon('Notifications');
        break;
      case 'settings':
        // Navigate to Settings Screen
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const SettingsScreen()),
        );
        break;
      case 'account':
        _showComingSoon('My Account');
        break;
      case 'business':
        _showComingSoon('My Business');
        break;
      default:
        break;
    }
  }

  void _handleBottomNavTap(int index) {
    setState(() => _selectedBottomNavIndex = index);
    
    switch (index) {
      case 0:
        break;
      case 1:
        _showComingSoon('Chat');
        break;
      case 2:
        _showComingSoon('Phone');
        break;
      case 3:
        _showComingSoon('Customer');
        break;
      case 4:
        _showComingSoon('Website');
        break;
    }
  }

  void _showComingSoon(String feature) {
    // Get current theme from BLoC for snackbar color
    final theme = context.read<ThemeBloc>().state.currentTheme;
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature - Coming Soon!'),
        backgroundColor: theme.mediumPurple, // Use theme color
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void _showLogoutDialog() {
    // Get current theme from BLoC for dialog button color
    final theme = context.read<ThemeBloc>().state.currentTheme;
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.of(context).pushReplacementNamed('/login');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: theme.mediumPurple, // Use theme color
            ),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Use BlocBuilder to listen to theme changes
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, state) {
        final theme = state.currentTheme;
        
        return Scaffold(
          key: _scaffoldKey,
          drawer: NavDrawer(onItemTap: _handleDrawerItemTap),
          body: Container(
            decoration: BoxDecoration(
              gradient: theme.primaryGradient, // Use theme gradient
            ),
            child: SafeArea(
              child: Column(
                children: [
                  CustomAppBar(
                    title: 'ADI SMART\nHOME',
                    scaffoldKey: _scaffoldKey,
                  ),
                  const SizedBox(
                    height: 10
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildWelcome(),
                          const BulletinSection(),
                          ShortcutsGrid(onShortcutTap: _handleShortcutTap),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          bottomNavigationBar: CustomBottomNavigation(
            selectedIndex: _selectedBottomNavIndex,
            onItemSelected: _handleBottomNavTap,
          ),
        );
      },
    );
  }

  Widget _buildWelcome() {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, state) {
        final theme = state.currentTheme;
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 4), // Reduced padding
          child: Text(
            'Welcome Tommy Nguyen,',
            style: TextStyle(
              color: theme.primaryText, // Use theme text color
              fontSize: 20,
              fontWeight: FontWeight.w500,
            ),
          ),
        );
      },
    );
  }
}