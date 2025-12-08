import 'package:equatable/equatable.dart';
import 'dart:io';

/// Base class for all business details events
abstract class BusinessDetailsEvent extends Equatable {
  const BusinessDetailsEvent();

  @override
  List<Object?> get props => [];
}

/// Event to load saved business details
class LoadBusinessDetails extends BusinessDetailsEvent {
  const LoadBusinessDetails();
}

/// Event to upload business logo
class UploadBusinessLogo extends BusinessDetailsEvent {
  final File logoFile;

  const UploadBusinessLogo(this.logoFile);

  @override
  List<Object?> get props => [logoFile.path];
}

/// Event to delete business logo
class DeleteBusinessLogo extends BusinessDetailsEvent {
  const DeleteBusinessLogo();
}

/// Event to update contact details
class UpdateContactDetails extends BusinessDetailsEvent {
  final String? businessPhone;
  final String? officePhone;
  final String? businessEmail;
  final String? businessWebsite;

  const UpdateContactDetails({
    this.businessPhone,
    this.officePhone,
    this.businessEmail,
    this.businessWebsite,
  });

  @override
  List<Object?> get props => [businessPhone, officePhone, businessEmail, businessWebsite];
}

/// Event to update emergency service details
class UpdateEmergencyService extends BusinessDetailsEvent {
  final bool providesEmergencyService;
  final String? emergencyPhoneNumber;

  const UpdateEmergencyService({
    required this.providesEmergencyService,
    this.emergencyPhoneNumber,
  });

  @override
  List<Object?> get props => [providesEmergencyService, emergencyPhoneNumber];
}

/// Event to update about section
class UpdateAboutSection extends BusinessDetailsEvent {
  final String? yearOfEstablishment;
  final String? numberOfEmployees;
  final bool? worksWithOtherBusiness;
  final String? businessDescription;

  const UpdateAboutSection({
    this.yearOfEstablishment,
    this.numberOfEmployees,
    this.worksWithOtherBusiness,
    this.businessDescription,
  });

  @override
  List<Object?> get props => [
    yearOfEstablishment,
    numberOfEmployees,
    worksWithOtherBusiness,
    businessDescription,
  ];
}

/// Event to update basic info
class UpdateBasicInfo extends BusinessDetailsEvent {
  final String? contactName;
  final String? businessName;

  const UpdateBasicInfo({
    this.contactName,
    this.businessName,
  });

  @override
  List<Object?> get props => [contactName, businessName];
}

/// Event to update location
class UpdateLocation extends BusinessDetailsEvent {
  final String? businessAddress;
  final String? city;
  final String? state;
  final String? postalCode;

  const UpdateLocation({
    this.businessAddress,
    this.city,
    this.state,
    this.postalCode,
  });

  @override
  List<Object?> get props => [businessAddress, city, state, postalCode];
}

/// Event to save all business details
class SaveBusinessDetails extends BusinessDetailsEvent {
  const SaveBusinessDetails();
}