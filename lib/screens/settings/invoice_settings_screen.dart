import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:nsmart_dashboard/blocs/settings/invoice/invoice_settings_bloc_export.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_bloc.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_state.dart';
import 'package:nsmart_dashboard/widgets/home/settings/app_appearance/components/message_helper.dart';
import 'package:nsmart_dashboard/widgets/home/settings/business_details/components/business_details_action_buttons.dart';
import 'package:nsmart_dashboard/widgets/home/settings/invoice/components/invoice_settings_app_bar.dart';
import 'package:nsmart_dashboard/widgets/home/settings/invoice/sections/auto_convert_section.dart';
import 'package:nsmart_dashboard/widgets/home/settings/invoice/sections/checks_payable_to_section.dart';
import 'package:nsmart_dashboard/widgets/home/settings/invoice/sections/due_terms_section.dart';
import 'package:nsmart_dashboard/widgets/home/settings/invoice/sections/invoice_capture_signature_section.dart';
import 'package:nsmart_dashboard/widgets/home/settings/invoice/sections/invoice_default_message_section.dart';
import 'package:nsmart_dashboard/widgets/home/settings/invoice/sections/invoice_number_section.dart';
import 'package:nsmart_dashboard/widgets/home/settings/invoice/sections/invoice_template_section.dart';
import 'package:nsmart_dashboard/widgets/home/settings/invoice/sections/invoice_terms_conditions_section.dart';
import 'package:nsmart_dashboard/widgets/home/settings/invoice/sections/payment_methods_section.dart';
import 'package:nsmart_dashboard/widgets/home/settings/invoice/sections/tipping_section.dart';
import '../../models/app_theme.dart';

/// Invoice Settings management screen
class InvoiceSettingsScreen extends StatefulWidget {
  const InvoiceSettingsScreen({Key? key}) : super(key: key);

  @override
  State<InvoiceSettingsScreen> createState() => _InvoiceSettingsScreenState();
}

class _InvoiceSettingsScreenState extends State<InvoiceSettingsScreen> {
  late TextEditingController _prefixController;
  late TextEditingController _nextNumberController;
  late TextEditingController _checksPayableController;
  late TextEditingController _defaultMessageController;
  late TextEditingController _termsController;

  @override
  void initState() {
    super.initState();
    _prefixController = TextEditingController();
    _nextNumberController = TextEditingController();
    _checksPayableController = TextEditingController();
    _defaultMessageController = TextEditingController();
    _termsController = TextEditingController();
    context.read<InvoiceSettingsBloc>().add(const LoadInvoiceSettings());
  }

  @override
  void dispose() {
    _prefixController.dispose();
    _nextNumberController.dispose();
    _checksPayableController.dispose();
    _defaultMessageController.dispose();
    _termsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InvoiceSettingsBloc, InvoiceSettingsState>(
      listener: _handleStateChanges,
      builder: (context, invoiceState) {
        return BlocBuilder<ThemeBloc, ThemeState>(
          builder: (context, themeState) {
            final theme = themeState.currentTheme;
            final data = invoiceState.data;

            return Scaffold(
              body: Container(
                decoration: BoxDecoration(
                  gradient: _buildBackgroundGradient(theme),
                ),
                child: SafeArea(
                  child: Column(
                    children: [
                      InvoiceSettingsAppBar(theme: theme),
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          child: Column(
                            children: [
                              // Invoice Number Section
                              InvoiceNumberSection(
                                prefixController: _prefixController,
                                nextNumberController: _nextNumberController,
                                theme: theme,
                              ),
                              const SizedBox(height: 32),

                              // Checks Payable To Section
                              ChecksPayableToSection(
                                checksPayableController:
                                    _checksPayableController,
                                theme: theme,
                              ),
                              const SizedBox(height: 32),

                              // Payment Methods Section
                              PaymentMethodsSection(
                                data: data,
                                theme: theme,
                              ),
                              const SizedBox(height: 32),

                              // Invoice Template Section
                              InvoiceTemplateSection(
                                data: data,
                                theme: theme,
                              ),
                              const SizedBox(height: 32),

                              // Tipping Section
                              TippingSection(
                                acceptTip: data.acceptTip,
                                theme: theme,
                              ),
                              const SizedBox(height: 32),

                              // Due Terms Section
                              DueTermsSection(
                                dueTerms: data.dueTerms,
                                theme: theme,
                              ),
                              const SizedBox(height: 32),

                              // Capture Signature Section
                              InvoiceCaptureSignatureSection(
                                captureSignature: data.captureSignature,
                                theme: theme,
                              ),
                              const SizedBox(height: 32),

                              // Auto Convert Section
                              AutoConvertSection(
                                autoConvertWorkOrder: data.autoConvertWorkOrder,
                                theme: theme,
                              ),
                              const SizedBox(height: 32),

                              // Default Message Section
                              InvoiceDefaultMessageSection(
                                messageController: _defaultMessageController,
                                theme: theme,
                              ),
                              const SizedBox(height: 32),

                              // Terms & Conditions Section
                              InvoiceTermsConditionsSection(
                                termsController: _termsController,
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
      BuildContext context, InvoiceSettingsState state) {
    if (state is InvoiceSettingsLoaded) {
      _prefixController.text = state.data.prefix;
      _nextNumberController.text = state.data.nextNumber;
      _checksPayableController.text = state.data.checksPayableTo;
      _defaultMessageController.text = state.data.defaultMessage;
      _termsController.text = state.data.termsConditions;
    } else if (state is InvoiceSettingsSaved) {
      MessageHelper.showSuccess(
        context,
        'Invoice settings saved successfully!',
      );
    } else if (state is InvoiceSettingsError) {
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
    context.read<InvoiceSettingsBloc>().add(const SaveInvoiceSettings());
  }
}