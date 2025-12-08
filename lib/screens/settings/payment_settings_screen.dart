import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/payment/payment_settings_bloc_export.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_bloc.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_state.dart';
import 'package:nsmart_dashboard/widgets/home/settings/app_appearance/components/message_helper.dart';
import 'package:nsmart_dashboard/widgets/home/settings/payment/components/payment_settings_app_bar.dart';
import 'package:nsmart_dashboard/widgets/home/settings/payment/dialogs/converge_disconnect_dialog.dart';
import 'package:nsmart_dashboard/widgets/home/settings/payment/dialogs/converge_setup_dialog.dart';
import 'package:nsmart_dashboard/widgets/home/settings/payment/sections/converge_card_section.dart';
import '../../models/app_theme.dart';

/// Payment Settings management screen
class PaymentSettingsScreen extends StatelessWidget {
  const PaymentSettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PaymentSettingsBloc, PaymentSettingsState>(
      listener: _handleStateChanges,
      builder: (context, paymentState) {
        return BlocBuilder<ThemeBloc, ThemeState>(
          builder: (context, themeState) {
            final theme = themeState.currentTheme;
            final data = paymentState.data;

            return Scaffold(
              body: Container(
                decoration: BoxDecoration(
                  gradient: _buildBackgroundGradient(theme),
                ),
                child: SafeArea(
                  child: Column(
                    children: [
                      PaymentSettingsAppBar(theme: theme),
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(vertical: 32),
                          child: Column(
                            children: [
                              const SizedBox(height: 32),

                              // Converge Card Section
                              ConvergeCardSection(
                                data: data,
                                theme: theme,
                                onSetupTap: () => _showSetupDialog(context, theme),
                                onDisconnectTap: () =>
                                    _showDisconnectDialog(context, theme),
                              ),

                              const SizedBox(height: 32),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _handleStateChanges(
      BuildContext context, PaymentSettingsState state) {
    if (state is PaymentSettingsSaved) {
      MessageHelper.showSuccess(
        context,
        'Payment settings saved successfully!',
      );
    } else if (state is PaymentSettingsError) {
      MessageHelper.showError(context, state.message);
    }
  }

  LinearGradient _buildBackgroundGradient(AppTheme theme) {
    return theme.isDark
        ? LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [theme.darkPurple, theme.deepPurple, Colors.black],
          )
        : const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFF5F7FA), Color(0xFFE8EEF5), Color(0xFFD6E4F0)],
          );
  }

  void _showSetupDialog(BuildContext context, AppTheme theme) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) => ConvergeSetupDialog(theme: theme),
    );
  }

  void _showDisconnectDialog(BuildContext context, AppTheme theme) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) => ConvergeDisconnectDialog(theme: theme),
    );
  }
}