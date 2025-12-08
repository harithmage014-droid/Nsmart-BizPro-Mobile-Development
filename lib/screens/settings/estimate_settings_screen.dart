import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:nsmart_dashboard/blocs/settings/estimate/estimate_settings_bloc_export.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_bloc.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_state.dart';
import 'package:nsmart_dashboard/widgets/home/settings/estimate/components/estimate_settings_app_bar.dart';
import 'package:nsmart_dashboard/widgets/home/settings/estimate/sections/capture_signature_section.dart';
import 'package:nsmart_dashboard/widgets/home/settings/estimate/sections/default_message_section.dart';
import 'package:nsmart_dashboard/widgets/home/settings/estimate/sections/estimate_number_section.dart';
import 'package:nsmart_dashboard/widgets/home/settings/estimate/sections/expire_period_section.dart';
import 'package:nsmart_dashboard/widgets/home/settings/estimate/sections/template_options_section.dart';
import 'package:nsmart_dashboard/widgets/home/settings/estimate/sections/terms_conditions_section.dart';
import 'package:nsmart_dashboard/widgets/home/settings/business_details/components/business_details_action_buttons.dart';
import 'package:nsmart_dashboard/widgets/home/settings/app_appearance/components/message_helper.dart';
import '../../models/app_theme.dart';

/// Estimate Settings management screen
class EstimateSettingsScreen extends StatefulWidget {
  const EstimateSettingsScreen({Key? key}) : super(key: key);

  @override
  State<EstimateSettingsScreen> createState() => _EstimateSettingsScreenState();
}

class _EstimateSettingsScreenState extends State<EstimateSettingsScreen> {
  late TextEditingController _prefixController;
  late TextEditingController _nextNumberController;

  @override
  void initState() {
    super.initState();
    _prefixController = TextEditingController();
    _nextNumberController = TextEditingController();
    context.read<EstimateSettingsBloc>().add(const LoadEstimateSettings());
  }

  @override
  void dispose() {
    _prefixController.dispose();
    _nextNumberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EstimateSettingsBloc, EstimateSettingsState>(
      listener: _handleStateChanges,
      builder: (context, estimateState) {
        return BlocBuilder<ThemeBloc, ThemeState>(
          builder: (context, themeState) {
            final theme = themeState.currentTheme;
            final data = estimateState.data;

            return Scaffold(
              body: Container(
                decoration: BoxDecoration(
                  gradient: _buildBackgroundGradient(theme),
                ),
                child: SafeArea(
                  child: Column(
                    children: [
                      EstimateSettingsAppBar(theme: theme),
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          child: Column(
                            children: [
                              // Estimate Number Section
                              EstimateNumberSection(
                                prefixController: _prefixController,
                                nextNumberController: _nextNumberController,
                                theme: theme,
                              ),
                              const SizedBox(height: 32),

                              // Expire Period Section
                              ExpirePeriodSection(
                                currentPeriod: data.expirePeriod,
                                theme: theme,
                              ),
                              const SizedBox(height: 32),

                              // Capture Signature Section
                              CaptureSignatureSection(
                                captureSignature: data.captureSignature,
                                theme: theme,
                              ),
                              const SizedBox(height: 32),

                              // Template Options Section
                              TemplateOptionsSection(
                                data: data,
                                theme: theme,
                              ),
                              const SizedBox(height: 32),

                              // Default Message Section
                              DefaultMessageSection(
                                message: data.defaultMessage,
                                theme: theme,
                              ),
                              const SizedBox(height: 32),

                              // Terms & Conditions Section
                              TermsConditionsSection(
                                terms: data.termsConditions,
                                theme: theme,
                              ),
                              const SizedBox(height: 32),

                              // Save/Cancel Buttons
                              BusinessDetailsActionButtons(
                                theme: theme,
                                onSave: _handleSave,
                                onCancel: () => context.pop(),
                              ),
                              const SizedBox(height: 20),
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

  void _handleStateChanges(BuildContext context, EstimateSettingsState state) {
    if (state is EstimateSettingsLoaded) {
      _prefixController.text = state.data.prefix;
      _nextNumberController.text = state.data.nextNumber;
    } else if (state is EstimateSettingsSaved) {
      MessageHelper.showSuccess(
        context,
        'Estimate settings saved successfully!',
      );
    } else if (state is EstimateSettingsError) {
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

  void _handleSave() {
    context.read<EstimateSettingsBloc>().add(const SaveEstimateSettings());
  }
}