import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/business_details/business_details_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/business_details/business_details_event.dart';

/// Helper class to handle form save operations
class FormSaveHandler {
  /// Save all business details form data
  static void save(
    BuildContext context, {
    required TextEditingController contactNameController,
    required TextEditingController businessNameController,
    required TextEditingController businessAddressController,
    required TextEditingController cityController,
    required TextEditingController stateController,
    required TextEditingController postalCodeController,
    required TextEditingController businessPhoneController,
    required TextEditingController officePhoneController,
    required TextEditingController businessEmailController,
    required TextEditingController businessWebsiteController,
    required TextEditingController emergencyPhoneController,
    required TextEditingController yearEstablishedController,
    required TextEditingController numberOfEmployeesController,
    required TextEditingController businessDescriptionController,
  }) {
    final bloc = context.read<BusinessDetailsBloc>();

    // Update basic info
    bloc.add(UpdateBasicInfo(
      contactName: contactNameController.text,
      businessName: businessNameController.text,
    ));

    // Update location
    bloc.add(UpdateLocation(
      businessAddress: businessAddressController.text,
      city: cityController.text,
      state: stateController.text,
      postalCode: postalCodeController.text,
    ));

    // Update contact details
    bloc.add(UpdateContactDetails(
      businessPhone: businessPhoneController.text,
      officePhone: officePhoneController.text,
      businessEmail: businessEmailController.text,
      businessWebsite: businessWebsiteController.text,
    ));

    // Update emergency service
    bloc.add(UpdateEmergencyService(
      providesEmergencyService: bloc.state.data.providesEmergencyService,
      emergencyPhoneNumber: emergencyPhoneController.text,
    ));

    // Update about section
    bloc.add(UpdateAboutSection(
      yearOfEstablishment: yearEstablishedController.text,
      numberOfEmployees: numberOfEmployeesController.text,
      worksWithOtherBusiness: bloc.state.data.worksWithOtherBusiness,
      businessDescription: businessDescriptionController.text,
    ));

    // Save everything
    bloc.add(const SaveBusinessDetails());
  }
}