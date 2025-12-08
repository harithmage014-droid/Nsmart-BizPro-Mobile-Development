import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:nsmart_dashboard/screens/settings/settings_screen.dart';

// Screens
import '../screens/home_screen.dart';
import '../screens/settings/app_theme_screen.dart';
import '../screens/settings/app_appearance_screen.dart';
import '../screens/settings/business_details_screen.dart';
import '../screens/settings/linked_accounts_screen.dart';
import '../screens/settings/calendar_settings_screen.dart';
import '../screens/settings/estimate_settings_screen.dart';
import '../screens/settings/work_order_settings_screen.dart';
import '../screens/settings/job_settings_screen.dart';
import '../screens/settings/invoice_settings_screen.dart';
import '../screens/settings/payment_settings_screen.dart';

// BLoCs
import '../blocs/settings/app_appearance/app_appearance_bloc.dart';
import '../blocs/settings/app_appearance/app_appearance_event.dart';
import '../blocs/settings/business_details/business_details_bloc.dart';
import '../blocs/settings/business_details/business_details_event.dart';
import '../blocs/settings/linked_accounts/linked_accounts_bloc.dart';
import '../blocs/settings/linked_accounts/linked_accounts_event.dart';
import '../blocs/settings/calendar/calendar_settings_bloc.dart';
import '../blocs/settings/calendar/calendar_settings_event.dart';
import '../blocs/settings/estimate/estimate_settings_bloc.dart';
import '../blocs/settings/estimate/estimate_settings_event.dart';
import '../blocs/settings/work_order/work_order_settings_bloc_export.dart';
import '../blocs/settings/job/job_settings_bloc_export.dart';
import '../blocs/settings/invoice/invoice_settings_bloc_export.dart';
import '../blocs/settings/payment/payment_settings_bloc_export.dart';

//Global router configuration for the entire app
final GoRouter appRouter = GoRouter(
  initialLocation: '/home',
  debugLogDiagnostics: true,
  routes: [
    // Home Screen
    GoRoute(
      path: '/home',
      name: 'home',
      builder: (context, state) => const HomeScreen(),
    ),

    // Settings Root
    GoRoute(
      path: '/settings',
      name: 'settings',
      builder: (context, state) => const SettingsScreen(),
      routes: [
        // App Theme
        GoRoute(
          path: 'theme',
          name: 'app-theme',
          builder: (context, state) => const AppThemeScreen(),
        ),

        // App Appearance
        GoRoute(
          path: 'appearance',
          name: 'app-appearance',
          builder: (context, state) => BlocProvider(
            create: (context) => AppAppearanceBloc()
              ..add(const LoadAppearanceSettings()),
            child: const AppAppearanceScreen(),
          ),
        ),

        // Business Details
        GoRoute(
          path: 'business-details',
          name: 'business-details',
          builder: (context, state) => BlocProvider(
            create: (context) => BusinessDetailsBloc()
              ..add(const LoadBusinessDetails()),
            child: const BusinessDetailsScreen(),
          ),
        ),

        // Linked Accounts
        GoRoute(
          path: 'linked-accounts',
          name: 'linked-accounts',
          builder: (context, state) => BlocProvider(
            create: (context) => LinkedAccountsBloc()
              ..add(const LoadLinkedAccounts()),
            child: const LinkedAccountsScreen(),
          ),
        ),

        // Calendar Settings
        GoRoute(
          path: 'calendar',
          name: 'calendar-settings',
          builder: (context, state) => BlocProvider(
            create: (context) => CalendarSettingsBloc()
              ..add(const LoadCalendarSettings()),
            child: const CalendarSettingsScreen(),
          ),
        ),

        // Estimate Settings
        GoRoute(
          path: 'estimate',
          name: 'estimate-settings',
          builder: (context, state) => BlocProvider(
            create: (context) => EstimateSettingsBloc()
              ..add(const LoadEstimateSettings()),
            child: const EstimateSettingsScreen(),
          ),
        ),

        // Work Order Settings
        GoRoute(
          path: 'work-order',
          name: 'work-order-settings',
          builder: (context, state) => BlocProvider(
            create: (context) => WorkOrderSettingsBloc()
              ..add(const LoadWorkOrderSettings()),
            child: const WorkOrderSettingsScreen(),
          ),
        ),
        // Job Settings
        GoRoute(
          path: 'job',
          name: 'job-settings',
          builder: (context, state) => BlocProvider(
            create: (context) => JobSettingsBloc()
              ..add(const LoadJobSettings()),
            child: const JobSettingsScreen(),
          ),
        ),
        // Invoice Settings
        GoRoute(
          path: 'invoice',
          name: 'invoice-settings',
          builder: (context, state) => BlocProvider(
            create: (context) => InvoiceSettingsBloc()
              ..add(const LoadInvoiceSettings()),
            child: const InvoiceSettingsScreen(),
          ),
        ),
        GoRoute(
          path: 'payment',
          name: 'payment-settings',
          builder: (context, state) => BlocProvider(
            create: (context) => PaymentSettingsBloc()
              ..add(const LoadPaymentSettings()),
            child: const PaymentSettingsScreen(),
          ),
        ),
        GoRoute(
          path: 'expense-categories',
          name: 'expense-categories',
          builder: (context, state) => const SettingsScreen(),
        ),
        GoRoute(
          path: 'notifications',
          name: 'notifications-settings',
          builder: (context, state) => const SettingsScreen(),
        ),
        GoRoute(
          path: 'tax-rates',
          name: 'tax-rates',
          builder: (context, state) => const SettingsScreen(),
        ),
        GoRoute(
          path: 'display-features',
          name: 'display-features',
          builder: (context, state) => const SettingsScreen(),
        ),
      ],
    ),
  ],
);