import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:nsmart_dashboard/blocs/settings/work_order/work_order_settings_bloc_export.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_bloc.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_state.dart';
import 'package:nsmart_dashboard/widgets/home/settings/work_order/components/work_order_settings_app_bar.dart';
import 'package:nsmart_dashboard/widgets/home/settings/work_order/sections/work_order_number_section.dart';
import 'package:nsmart_dashboard/widgets/home/settings/work_order/sections/work_order_signature_section.dart';
import 'package:nsmart_dashboard/widgets/home/settings/business_details/components/business_details_action_buttons.dart';
import 'package:nsmart_dashboard/widgets/home/settings/app_appearance/components/message_helper.dart';
import '../../models/app_theme.dart';

//Work Order Settings management screen
class WorkOrderSettingsScreen extends StatefulWidget {
  const WorkOrderSettingsScreen({Key? key}) : super(key: key);

  @override
  State<WorkOrderSettingsScreen> createState() =>
      _WorkOrderSettingsScreenState();
}

class _WorkOrderSettingsScreenState extends State<WorkOrderSettingsScreen> {
  late TextEditingController _prefixController;
  late TextEditingController _nextNumberController;

  @override
  void initState() {
    super.initState();
    _prefixController = TextEditingController();
    _nextNumberController = TextEditingController();
    context.read<WorkOrderSettingsBloc>().add(const LoadWorkOrderSettings());
  }

  @override
  void dispose() {
    _prefixController.dispose();
    _nextNumberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<WorkOrderSettingsBloc, WorkOrderSettingsState>(
      listener: _handleStateChanges,
      builder: (context, workOrderState) {
        return BlocBuilder<ThemeBloc, ThemeState>(
          builder: (context, themeState) {
            final theme = themeState.currentTheme;
            final data = workOrderState.data;

            return Scaffold(
              body: Container(
                decoration: BoxDecoration(
                  gradient: _buildBackgroundGradient(theme),
                ),
                child: SafeArea(
                  child: Column(
                    children: [
                      WorkOrderSettingsAppBar(theme: theme),
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          child: Column(
                            children: [
                              // Work Order Number Section
                              WorkOrderNumberSection(
                                prefixController: _prefixController,
                                nextNumberController: _nextNumberController,
                                theme: theme,
                              ),
                              const SizedBox(height: 32),

                              // Capture Signature Section
                              WorkOrderSignatureSection(
                                captureSignature: data.captureSignature,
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

  void _handleStateChanges(
      BuildContext context, WorkOrderSettingsState state) {
    if (state is WorkOrderSettingsLoaded) {
      _prefixController.text = state.data.prefix;
      _nextNumberController.text = state.data.nextNumber;
    } else if (state is WorkOrderSettingsSaved) {
      MessageHelper.showSuccess(
        context,
        'Work Order settings saved successfully!',
      );
    } else if (state is WorkOrderSettingsError) {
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
    context.read<WorkOrderSettingsBloc>().add(const SaveWorkOrderSettings());
  }
}