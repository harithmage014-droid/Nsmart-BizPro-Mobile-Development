import 'package:equatable/equatable.dart';
import 'dart:io';

/// Model class for business details data
class BusinessDetailsData {
  // Logo
  final String? logoPath;
  
  // Basic Info
  final String? contactName;
  final String? businessName;
  
  // Location
  final String? businessAddress;
  final String? city;
  final String? state;
  final String? postalCode;
  
  // Contact Details
  final String? businessPhone;
  final String? officePhone;
  final String? businessEmail;
  final String? businessWebsite;
  
  // Emergency Service
  final bool providesEmergencyService;
  final String? emergencyPhoneNumber;
  
  // About
  final String? yearOfEstablishment;
  final String? numberOfEmployees;
  final bool worksWithOtherBusiness;
  final String? businessDescription;

  const BusinessDetailsData({
    this.logoPath,
    this.contactName,
    this.businessName,
    this.businessAddress,
    this.city,
    this.state,
    this.postalCode,
    this.businessPhone,
    this.officePhone,
    this.businessEmail,
    this.businessWebsite,
    this.providesEmergencyService = false,
    this.emergencyPhoneNumber,
    this.yearOfEstablishment,
    this.numberOfEmployees,
    this.worksWithOtherBusiness = false,
    this.businessDescription,
  });

  BusinessDetailsData copyWith({
    String? logoPath,
    bool clearLogo = false,
    String? contactName,
    String? businessName,
    String? businessAddress,
    String? city,
    String? state,
    String? postalCode,
    String? businessPhone,
    String? officePhone,
    String? businessEmail,
    String? businessWebsite,
    bool? providesEmergencyService,
    String? emergencyPhoneNumber,
    String? yearOfEstablishment,
    String? numberOfEmployees,
    bool? worksWithOtherBusiness,
    String? businessDescription,
  }) {
    return BusinessDetailsData(
      logoPath: clearLogo ? null : (logoPath ?? this.logoPath),
      contactName: contactName ?? this.contactName,
      businessName: businessName ?? this.businessName,
      businessAddress: businessAddress ?? this.businessAddress,
      city: city ?? this.city,
      state: state ?? this.state,
      postalCode: postalCode ?? this.postalCode,
      businessPhone: businessPhone ?? this.businessPhone,
      officePhone: officePhone ?? this.officePhone,
      businessEmail: businessEmail ?? this.businessEmail,
      businessWebsite: businessWebsite ?? this.businessWebsite,
      providesEmergencyService: providesEmergencyService ?? this.providesEmergencyService,
      emergencyPhoneNumber: emergencyPhoneNumber ?? this.emergencyPhoneNumber,
      yearOfEstablishment: yearOfEstablishment ?? this.yearOfEstablishment,
      numberOfEmployees: numberOfEmployees ?? this.numberOfEmployees,
      worksWithOtherBusiness: worksWithOtherBusiness ?? this.worksWithOtherBusiness,
      businessDescription: businessDescription ?? this.businessDescription,
    );
  }

  File? get logoFile {
    if (logoPath != null) {
      return File(logoPath!);
    }
    return null;
  }

  bool get hasLogo => logoPath != null;
}

/// Base class for all business details states
abstract class BusinessDetailsState extends Equatable {
  final BusinessDetailsData data;

  const BusinessDetailsState(this.data);

  @override
  List<Object?> get props => [
    data.logoPath,
    data.contactName,
    data.businessName,
    data.businessAddress,
    data.city,
    data.state,
    data.postalCode,
    data.businessPhone,
    data.officePhone,
    data.businessEmail,
    data.businessWebsite,
    data.providesEmergencyService,
    data.emergencyPhoneNumber,
    data.yearOfEstablishment,
    data.numberOfEmployees,
    data.worksWithOtherBusiness,
    data.businessDescription,
  ];
}

/// Initial state
class BusinessDetailsInitial extends BusinessDetailsState {
  const BusinessDetailsInitial() : super(const BusinessDetailsData());
}

/// State when details are being loaded
class BusinessDetailsLoading extends BusinessDetailsState {
  const BusinessDetailsLoading(BusinessDetailsData data) : super(data);
}

/// State when details have been successfully loaded/updated
class BusinessDetailsLoaded extends BusinessDetailsState {
  const BusinessDetailsLoaded(BusinessDetailsData data) : super(data);
}

/// State when saving
class BusinessDetailsSaving extends BusinessDetailsState {
  const BusinessDetailsSaving(BusinessDetailsData data) : super(data);
}

/// State when save is successful
class BusinessDetailsSaved extends BusinessDetailsState {
  const BusinessDetailsSaved(BusinessDetailsData data) : super(data);
}

/// State when an error occurs
class BusinessDetailsError extends BusinessDetailsState {
  final String message;

  const BusinessDetailsError(BusinessDetailsData data, this.message) : super(data);

  @override
  List<Object?> get props => [...super.props, message];
}