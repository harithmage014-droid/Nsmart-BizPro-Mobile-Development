import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:nsmart_dashboard/blocs/settings/business_details/business_details_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/business_details/business_details_event.dart';
import 'package:nsmart_dashboard/blocs/settings/linked_accounts/linked_accounts_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/linked_accounts/linked_accounts_event.dart';
import 'package:nsmart_dashboard/blocs/settings/calendar/calendar_settings_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/calendar/calendar_settings_event.dart';
import 'package:nsmart_dashboard/blocs/settings/estimate/estimate_settings_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/estimate/estimate_settings_event.dart';
import 'package:nsmart_dashboard/blocs/settings/app_appearance/app_appearance_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/app_appearance/app_appearance_event.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_bloc.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_state.dart';
import 'package:nsmart_dashboard/screens/settings/app_appearance_screen.dart';
import 'package:nsmart_dashboard/screens/settings/business_details_screen.dart';
import 'package:nsmart_dashboard/screens/settings/linked_accounts_screen.dart';
import 'package:nsmart_dashboard/screens/settings/calendar_settings_screen.dart';
import 'package:nsmart_dashboard/screens/settings/estimate_settings_screen.dart';
import 'package:nsmart_dashboard/screens/settings/app_theme_screen.dart';
import 'package:nsmart_dashboard/widgets/home/settings/settings_screen/components/settings_screen_app_bar.dart';
import 'package:nsmart_dashboard/widgets/home/settings/settings_screen/components/settings_section_header.dart';
import 'package:nsmart_dashboard/widgets/home/settings/shared/modern_settings_card.dart';
import '../../models/app_theme.dart';

//Main Settings screen
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, state) {
        final theme = state.currentTheme;

        return Scaffold(
          body: Container(
            decoration: BoxDecoration(
              gradient: _buildBackgroundGradient(theme),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  SettingsScreenAppBar(theme: theme),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      children: [
                        // APPEARANCE & DISPLAY Section
                        _buildAppearanceSection(context, theme),
                        const SizedBox(height: 32),

                        // BRANDING & ACCOUNTS Section
                        _buildBrandingSection(context, theme),
                        const SizedBox(height: 32),

                        // BUSINESS TOOLS Section
                        _buildBusinessToolsSection(context, theme),
                        const SizedBox(height: 32),

                        // FINANCE & NOTIFICATIONS Section
                        _buildFinanceSection(context, theme),
                        const SizedBox(height: 32),

                        // ADVANCED Section
                        _buildAdvancedSection(context, theme),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildAppearanceSection(BuildContext context, AppTheme theme) {
    return Column(
      children: [
        SettingsSectionHeader(
          title: 'APPEARANCE & DISPLAY',
          theme: theme,
        ),
        const SizedBox(height: 16),
        ModernSettingsCard(
          icon: Icons.palette_outlined,
          title: 'App Appearance',
          subtitle: 'Dark mode, royal mode & more',
          onTap: () => _navigateToAppAppearance(context),
          theme: theme,
        ),
        const SizedBox(height: 12),
        ModernSettingsCard(
          icon: Icons.color_lens_outlined,
          title: 'App Theme',
          subtitle: 'Choose your color scheme',
          onTap: () => _navigateToAppTheme(context),
          theme: theme,
        ),
      ],
    );
  }

  Widget _buildBrandingSection(BuildContext context, AppTheme theme) {
    return Column(
      children: [
        SettingsSectionHeader(
          title: 'BRANDING & ACCOUNTS',
          theme: theme,
        ),
        const SizedBox(height: 16),
        ModernSettingsCard(
          icon: Icons.image_outlined,
          title: 'Business Details',
          subtitle: 'Logo, contact info & company details',
          onTap: () => _navigateToBusinessDetails(context),
          theme: theme,
        ),
        const SizedBox(height: 12),
        ModernSettingsCard(
          icon: Icons.link_outlined,
          title: 'Manage Linked Accounts',
          subtitle: 'Connect external services',
          onTap: () => _navigateToLinkedAccounts(context),
          theme: theme,
        ),
      ],
    );
  }

  Widget _buildBusinessToolsSection(BuildContext context, AppTheme theme) {
    return Column(
      children: [
        SettingsSectionHeader(
          title: 'BUSINESS TOOLS',
          theme: theme,
        ),
        const SizedBox(height: 16),
        ModernSettingsCard(
          icon: Icons.calendar_today_outlined,
          title: 'Calendar',
          subtitle: 'Schedule & appointments',
          onTap: () => _navigateToCalendar(context),
          theme: theme,
        ),
        const SizedBox(height: 12),
        ModernSettingsCard(
          icon: Icons.description_outlined,
          title: 'Estimate',
          subtitle: 'Estimate templates & settings',
          onTap: () => _navigateToEstimate(context),
          theme: theme,
        ),
        const SizedBox(height: 12),
        ModernSettingsCard(
          icon: Icons.work_outline,
          title: 'Work Order',
          subtitle: 'Work order configuration',
          onTap: () => context.push('/settings/work-order'),
          theme: theme,
        ),
        const SizedBox(height: 12),
        ModernSettingsCard(
          icon: Icons.construction_outlined,
          title: 'Job',
          subtitle: 'Job types & settings',
          onTap: () => context.push('/settings/job'),
          theme: theme,
        ),
        const SizedBox(height: 12),
        ModernSettingsCard(
          icon: Icons.receipt_long_outlined,
          title: 'Invoice',
          subtitle: 'Invoice templates & numbering',
          onTap: () => context.push('/settings/invoice'),
          theme: theme,
        ),
      ],
    );
  }

  Widget _buildFinanceSection(BuildContext context, AppTheme theme) {
    return Column(
      children: [
        SettingsSectionHeader(
          title: 'FINANCE & NOTIFICATIONS',
          theme: theme,
        ),
        const SizedBox(height: 16),
        ModernSettingsCard(
          icon: Icons.payment_outlined,
          title: 'Payment Settings',
          subtitle: 'Payment methods & gateways',
          onTap: () => context.push('/settings/payment'),
          theme: theme,
        ),
        const SizedBox(height: 12),
        ModernSettingsCard(
          icon: Icons.category_outlined,
          title: 'Expense Categories',
          subtitle: 'Manage expense categories',
          onTap: () => _showComingSoon(context, 'Expense Categories', theme),
          theme: theme,
        ),
        const SizedBox(height: 12),
        ModernSettingsCard(
          icon: Icons.notifications_outlined,
          title: 'Notifications',
          subtitle: 'Notification preferences',
          onTap: () => _showComingSoon(context, 'Notifications', theme),
          theme: theme,
        ),
        const SizedBox(height: 12),
        ModernSettingsCard(
          icon: Icons.percent_outlined,
          title: 'Tax Rates',
          subtitle: 'Configure tax rates',
          onTap: () => _showComingSoon(context, 'Tax Rates', theme),
          theme: theme,
        ),
      ],
    );
  }

  Widget _buildAdvancedSection(BuildContext context, AppTheme theme) {
    return Column(
      children: [
        SettingsSectionHeader(
          title: 'ADVANCED',
          theme: theme,
        ),
        const SizedBox(height: 16),
        ModernSettingsCard(
          icon: Icons.display_settings_outlined,
          title: 'Display Features',
          subtitle: 'Advanced display options',
          onTap: () => _showComingSoon(context, 'Display Features', theme),
          theme: theme,
        ),
      ],
    );
  }

  // Navigation methods
  void _navigateToAppAppearance(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (context) => AppAppearanceBloc()
            ..add(const LoadAppearanceSettings()),
          child: const AppAppearanceScreen(),
        ),
      ),
    );
  }

  void _navigateToAppTheme(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const AppThemeScreen(),
      ),
    );
  }

  void _navigateToBusinessDetails(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (context) => BusinessDetailsBloc()
            ..add(const LoadBusinessDetails()),
          child: const BusinessDetailsScreen(),
        ),
      ),
    );
  }

  void _navigateToLinkedAccounts(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (context) => LinkedAccountsBloc()
            ..add(const LoadLinkedAccounts()),
          child: const LinkedAccountsScreen(),
        ),
      ),
    );
  }

  void _navigateToCalendar(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (context) => CalendarSettingsBloc()
            ..add(const LoadCalendarSettings()),
          child: const CalendarSettingsScreen(),
        ),
      ),
    );
  }

  void _navigateToEstimate(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (context) => EstimateSettingsBloc()
            ..add(const LoadEstimateSettings()),
          child: const EstimateSettingsScreen(),
        ),
      ),
    );
  }

  LinearGradient _buildBackgroundGradient(AppTheme theme) {
    return theme.isDark
        ? LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              theme.darkPurple,
              theme.deepPurple,
              Colors.black,
            ],
          )
        : const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFF5F7FA),
              Color(0xFFE8EEF5),
              Color(0xFFD6E4F0),
            ],
          );
  }

  void _showComingSoon(BuildContext context, String feature, AppTheme theme) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature - Coming Soon!'),
        backgroundColor: theme.mediumPurple,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}