import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/business_details/business_details_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/business_details/business_details_event.dart';
import 'package:nsmart_dashboard/blocs/settings/business_details/business_details_state.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_bloc.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_state.dart';
import 'package:nsmart_dashboard/widgets/home/settings/business_details/modern_logo_upload_card.dart';
import 'package:nsmart_dashboard/widgets/home/settings/app_appearance/components/message_helper.dart';
import 'package:nsmart_dashboard/widgets/home/settings/shared/modern_section_header.dart';
import 'package:nsmart_dashboard/widgets/home/settings/business_details/components/business_details_app_bar.dart';
import 'package:nsmart_dashboard/widgets/home/settings/business_details/components/modern_text_field.dart';
import 'package:nsmart_dashboard/widgets/home/settings/business_details/components/modern_radio_question.dart';
import 'package:nsmart_dashboard/widgets/home/settings/business_details/components/business_details_action_buttons.dart';
import 'package:nsmart_dashboard/widgets/home/settings/business_details/components/logo_upload_handler.dart';
import 'package:nsmart_dashboard/widgets/home/settings/business_details/components/form_save_handler.dart';
import '../../models/app_theme.dart';

class BusinessDetailsScreen extends StatefulWidget {
  const BusinessDetailsScreen({Key? key}) : super(key: key);

  @override
  State<BusinessDetailsScreen> createState() => _BusinessDetailsScreenState();
}

class _BusinessDetailsScreenState extends State<BusinessDetailsScreen> {
  final _contactNameController = TextEditingController();
  final _businessNameController = TextEditingController();
  final _businessAddressController = TextEditingController();
  final _cityController = TextEditingController();
  final _stateController = TextEditingController();
  final _postalCodeController = TextEditingController();
  final _businessPhoneController = TextEditingController();
  final _officePhoneController = TextEditingController();
  final _businessEmailController = TextEditingController();
  final _businessWebsiteController = TextEditingController();
  final _emergencyPhoneController = TextEditingController();
  final _yearEstablishedController = TextEditingController();
  final _numberOfEmployeesController = TextEditingController();
  final _businessDescriptionController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<BusinessDetailsBloc>().add(const LoadBusinessDetails());
  }

  @override
  void dispose() {
    _contactNameController.dispose();
    _businessNameController.dispose();
    _businessAddressController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _postalCodeController.dispose();
    _businessPhoneController.dispose();
    _officePhoneController.dispose();
    _businessEmailController.dispose();
    _businessWebsiteController.dispose();
    _emergencyPhoneController.dispose();
    _yearEstablishedController.dispose();
    _numberOfEmployeesController.dispose();
    _businessDescriptionController.dispose();
    super.dispose();
  }

  void _updateControllersFromState(BusinessDetailsData data) {
    _contactNameController.text = data.contactName ?? '';
    _businessNameController.text = data.businessName ?? '';
    _businessAddressController.text = data.businessAddress ?? '';
    _cityController.text = data.city ?? '';
    _stateController.text = data.state ?? '';
    _postalCodeController.text = data.postalCode ?? '';
    _businessPhoneController.text = data.businessPhone ?? '';
    _officePhoneController.text = data.officePhone ?? '';
    _businessEmailController.text = data.businessEmail ?? '';
    _businessWebsiteController.text = data.businessWebsite ?? '';
    _emergencyPhoneController.text = data.emergencyPhoneNumber ?? '';
    _yearEstablishedController.text = data.yearOfEstablishment ?? '';
    _numberOfEmployeesController.text = data.numberOfEmployees ?? '';
    _businessDescriptionController.text = data.businessDescription ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<BusinessDetailsBloc, BusinessDetailsState>(
      listener: (context, state) {
        if (state is BusinessDetailsLoaded) {
          _updateControllersFromState(state.data);
        } else if (state is BusinessDetailsSaved) {
          MessageHelper.showSuccess(
            context,
            'Business details saved successfully!',
          );
        } else if (state is BusinessDetailsError) {
          MessageHelper.showError(context, state.message);
        }
      },
      builder: (context, businessState) {
        return BlocBuilder<ThemeBloc, ThemeState>(
          builder: (context, themeState) {
            final theme = themeState.currentTheme;
            final data = businessState.data;

            return Scaffold(
              body: Container(
                decoration: BoxDecoration(
                  gradient: _buildBackgroundGradient(theme),
                ),
                child: SafeArea(
                  child: Column(
                    children: [
                      BusinessDetailsAppBar(theme: theme),
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          child: Column(
                            children: [
                              // Business Logo Section
                              ModernLogoUploadCard(
                                theme: theme,
                                selectedLogo: data.logoFile,
                                onUpload: () =>
                                    LogoUploadHandler.handleUpload(context),
                                onDelete: () =>
                                    LogoUploadHandler.handleDelete(context),
                              ),

                              const SizedBox(height: 32),

                              // Basic Info Section
                              _buildBasicInfoSection(theme),

                              const SizedBox(height: 32),

                              // Location Section
                              _buildLocationSection(theme),

                              const SizedBox(height: 32),

                              // Contact Details Section
                              _buildContactDetailsSection(theme),

                              const SizedBox(height: 32),

                              // Emergency Service Section
                              _buildEmergencyServiceSection(theme, data),

                              const SizedBox(height: 32),

                              // About ADI Section
                              _buildAboutSection(theme, data),

                              const SizedBox(height: 32),

                              // Save/Cancel Buttons
                              BusinessDetailsActionButtons(
                                theme: theme,
                                onSave: _handleSave,
                                onCancel: () => Navigator.pop(context),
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

  Widget _buildBasicInfoSection(AppTheme theme) {
    return Column(
      children: [
        ModernSectionHeader(title: 'BASIC INFO', theme: theme),
        const SizedBox(height: 16),
        ModernTextField(
          label: 'CONTACT NAME *',
          controller: _contactNameController,
          theme: theme,
        ),
        const SizedBox(height: 12),
        ModernTextField(
          label: 'BUSINESS NAME *',
          controller: _businessNameController,
          theme: theme,
        ),
      ],
    );
  }

  Widget _buildLocationSection(AppTheme theme) {
    return Column(
      children: [
        ModernSectionHeader(title: 'LOCATION', theme: theme),
        const SizedBox(height: 16),
        ModernTextField(
          label: 'BUSINESS ADDRESS *',
          controller: _businessAddressController,
          theme: theme,
        ),
        const SizedBox(height: 12),
        ModernTextField(
          label: 'CITY *',
          controller: _cityController,
          theme: theme,
        ),
        const SizedBox(height: 12),
        ModernTextField(
          label: 'STATE *',
          controller: _stateController,
          theme: theme,
        ),
        const SizedBox(height: 12),
        ModernTextField(
          label: 'POSTAL CODE *',
          controller: _postalCodeController,
          theme: theme,
          keyboardType: TextInputType.number,
        ),
      ],
    );
  }

  Widget _buildContactDetailsSection(AppTheme theme) {
    return Column(
      children: [
        ModernSectionHeader(title: 'CONTACT DETAILS', theme: theme),
        const SizedBox(height: 16),
        ModernTextField(
          label: 'BUSINESS PHONE *',
          controller: _businessPhoneController,
          theme: theme,
          keyboardType: TextInputType.phone,
        ),
        const SizedBox(height: 12),
        ModernTextField(
          label: 'OFFICE PHONE *',
          controller: _officePhoneController,
          theme: theme,
          keyboardType: TextInputType.phone,
        ),
        const SizedBox(height: 12),
        ModernTextField(
          label: 'BUSINESS EMAIL *',
          controller: _businessEmailController,
          theme: theme,
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 12),
        ModernTextField(
          label: 'BUSINESS WEBSITE (optional)',
          controller: _businessWebsiteController,
          theme: theme,
          keyboardType: TextInputType.url,
        ),
      ],
    );
  }

  Widget _buildEmergencyServiceSection(
    AppTheme theme,
    BusinessDetailsData data,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ModernRadioQuestion(
            question: 'DO YOU PROVIDE EMERGENCY SERVICE?',
            value: data.providesEmergencyService,
            onChanged: (value) {
              context.read<BusinessDetailsBloc>().add(
                    UpdateEmergencyService(providesEmergencyService: value),
                  );
            },
            theme: theme,
          ),
          if (data.providesEmergencyService) ...[
            const SizedBox(height: 12),
            ModernTextField(
              label: '24/7 EMERGENCY PHONE NUMBER',
              controller: _emergencyPhoneController,
              theme: theme,
              keyboardType: TextInputType.phone,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildAboutSection(AppTheme theme, BusinessDetailsData data) {
    return Column(
      children: [
        ModernSectionHeader(title: 'ABOUT ADI', theme: theme),
        const SizedBox(height: 16),
        ModernTextField(
          label: 'YEAR OF ESTABLISHMENT',
          controller: _yearEstablishedController,
          theme: theme,
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 12),
        ModernTextField(
          label: 'NUMBER OF EMPLOYEES',
          controller: _numberOfEmployeesController,
          theme: theme,
        ),
        const SizedBox(height: 12),
        ModernRadioQuestion(
          question: 'DO YOU WORK WITH OTHER BUSINESS OR SUB CONTRACT?',
          value: data.worksWithOtherBusiness,
          onChanged: (value) {
            context.read<BusinessDetailsBloc>().add(
                  UpdateAboutSection(worksWithOtherBusiness: value),
                );
          },
          theme: theme,
        ),
        const SizedBox(height: 12),
        ModernTextField(
          label: 'BUSINESS SHORT DESCRIPTION',
          controller: _businessDescriptionController,
          theme: theme,
          maxLines: 3,
        ),
      ],
    );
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
    FormSaveHandler.save(
      context,
      contactNameController: _contactNameController,
      businessNameController: _businessNameController,
      businessAddressController: _businessAddressController,
      cityController: _cityController,
      stateController: _stateController,
      postalCodeController: _postalCodeController,
      businessPhoneController: _businessPhoneController,
      officePhoneController: _officePhoneController,
      businessEmailController: _businessEmailController,
      businessWebsiteController: _businessWebsiteController,
      emergencyPhoneController: _emergencyPhoneController,
      yearEstablishedController: _yearEstablishedController,
      numberOfEmployeesController: _numberOfEmployeesController,
      businessDescriptionController: _businessDescriptionController,
    );
  }
}