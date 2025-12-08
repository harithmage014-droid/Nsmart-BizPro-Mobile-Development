import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:nsmart_dashboard/blocs/settings/job/job_settings_bloc_export.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_bloc.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_state.dart';
import 'package:nsmart_dashboard/widgets/home/settings/job/components/job_settings_app_bar.dart';
import 'package:nsmart_dashboard/widgets/home/settings/job/sections/job_number_section.dart';
import 'package:nsmart_dashboard/widgets/home/settings/business_details/components/business_details_action_buttons.dart';
import 'package:nsmart_dashboard/widgets/home/settings/app_appearance/components/message_helper.dart';
import '../../models/app_theme.dart';

/// Job Settings management screen
class JobSettingsScreen extends StatefulWidget {
  const JobSettingsScreen({Key? key}) : super(key: key);

  @override
  State<JobSettingsScreen> createState() => _JobSettingsScreenState();
}

class _JobSettingsScreenState extends State<JobSettingsScreen> {
  late TextEditingController _prefixController;
  late TextEditingController _nextNumberController;

  @override
  void initState() {
    super.initState();
    _prefixController = TextEditingController();
    _nextNumberController = TextEditingController();
    context.read<JobSettingsBloc>().add(const LoadJobSettings());
  }

  @override
  void dispose() {
    _prefixController.dispose();
    _nextNumberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<JobSettingsBloc, JobSettingsState>(
      listener: _handleStateChanges,
      builder: (context, jobState) {
        return BlocBuilder<ThemeBloc, ThemeState>(
          builder: (context, themeState) {
            final theme = themeState.currentTheme;
            // Removed unused 'data' variable - warning fixed! ✅

            return Scaffold(
              body: Container(
                decoration: BoxDecoration(
                  gradient: _buildBackgroundGradient(theme),
                ),
                child: SafeArea(
                  child: Column(
                    children: [
                      JobSettingsAppBar(theme: theme),
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          child: Column(
                            children: [
                              // Job Number Section
                              JobNumberSection(
                                prefixController: _prefixController,
                                nextNumberController: _nextNumberController,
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

  void _handleStateChanges(BuildContext context, JobSettingsState state) {
    if (state is JobSettingsLoaded) {
      _prefixController.text = state.data.prefix;
      _nextNumberController.text = state.data.nextNumber;
    } else if (state is JobSettingsSaved) {
      MessageHelper.showSuccess(
        context,
        'Job settings saved successfully!',
      );
    } else if (state is JobSettingsError) {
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
    context.read<JobSettingsBloc>().add(const SaveJobSettings());
  }
}