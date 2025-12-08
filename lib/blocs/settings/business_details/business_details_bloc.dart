import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'business_details_event.dart';
import 'business_details_state.dart';

/// BLoC that manages business details
class BusinessDetailsBloc extends Bloc<BusinessDetailsEvent, BusinessDetailsState> {
  static const String _logoPathKey = 'business_logo_path';
  static const String _contactNameKey = 'business_contact_name';
  static const String _businessNameKey = 'business_name';
  static const String _businessAddressKey = 'business_address';
  static const String _cityKey = 'business_city';
  static const String _stateKey = 'business_state';
  static const String _postalCodeKey = 'business_postal_code';
  static const String _businessPhoneKey = 'business_phone';
  static const String _officePhoneKey = 'business_office_phone';
  static const String _businessEmailKey = 'business_email';
  static const String _businessWebsiteKey = 'business_website';
  static const String _providesEmergencyServiceKey = 'provides_emergency_service';
  static const String _emergencyPhoneKey = 'emergency_phone';
  static const String _yearEstablishedKey = 'year_established';
  static const String _numberOfEmployeesKey = 'number_of_employees';
  static const String _worksWithOtherBusinessKey = 'works_with_other_business';
  static const String _businessDescriptionKey = 'business_description';

  BusinessDetailsBloc() : super(const BusinessDetailsInitial()) {
    on<LoadBusinessDetails>(_onLoadDetails);
    on<UploadBusinessLogo>(_onUploadLogo);
    on<DeleteBusinessLogo>(_onDeleteLogo);
    on<UpdateContactDetails>(_onUpdateContactDetails);
    on<UpdateEmergencyService>(_onUpdateEmergencyService);
    on<UpdateAboutSection>(_onUpdateAboutSection);
    on<UpdateBasicInfo>(_onUpdateBasicInfo);
    on<UpdateLocation>(_onUpdateLocation);
    on<SaveBusinessDetails>(_onSaveDetails);
  }

  /// Handle LoadBusinessDetails event
  Future<void> _onLoadDetails(
    LoadBusinessDetails event,
    Emitter<BusinessDetailsState> emit,
  ) async {
    try {
      emit(BusinessDetailsLoading(state.data));

      final prefs = await SharedPreferences.getInstance();

      final data = BusinessDetailsData(
        logoPath: prefs.getString(_logoPathKey),
        contactName: prefs.getString(_contactNameKey),
        businessName: prefs.getString(_businessNameKey),
        businessAddress: prefs.getString(_businessAddressKey),
        city: prefs.getString(_cityKey),
        state: prefs.getString(_stateKey),
        postalCode: prefs.getString(_postalCodeKey),
        businessPhone: prefs.getString(_businessPhoneKey),
        officePhone: prefs.getString(_officePhoneKey),
        businessEmail: prefs.getString(_businessEmailKey),
        businessWebsite: prefs.getString(_businessWebsiteKey),
        providesEmergencyService: prefs.getBool(_providesEmergencyServiceKey) ?? false,
        emergencyPhoneNumber: prefs.getString(_emergencyPhoneKey),
        yearOfEstablishment: prefs.getString(_yearEstablishedKey),
        numberOfEmployees: prefs.getString(_numberOfEmployeesKey),
        worksWithOtherBusiness: prefs.getBool(_worksWithOtherBusinessKey) ?? false,
        businessDescription: prefs.getString(_businessDescriptionKey),
      );

      emit(BusinessDetailsLoaded(data));
    } catch (e) {
      emit(BusinessDetailsError(state.data, 'Failed to load business details: $e'));
    }
  }

  /// Handle UploadBusinessLogo event
  Future<void> _onUploadLogo(
    UploadBusinessLogo event,
    Emitter<BusinessDetailsState> emit,
  ) async {
    try {
      final updatedData = state.data.copyWith(logoPath: event.logoFile.path);
      emit(BusinessDetailsLoaded(updatedData));
    } catch (e) {
      emit(BusinessDetailsError(state.data, 'Failed to upload logo: $e'));
    }
  }

  /// Handle DeleteBusinessLogo event
  Future<void> _onDeleteLogo(
    DeleteBusinessLogo event,
    Emitter<BusinessDetailsState> emit,
  ) async {
    try {
      final updatedData = state.data.copyWith(clearLogo: true);
      emit(BusinessDetailsLoaded(updatedData));
    } catch (e) {
      emit(BusinessDetailsError(state.data, 'Failed to delete logo: $e'));
    }
  }

  /// Handle UpdateContactDetails event
  Future<void> _onUpdateContactDetails(
    UpdateContactDetails event,
    Emitter<BusinessDetailsState> emit,
  ) async {
    try {
      final updatedData = state.data.copyWith(
        businessPhone: event.businessPhone,
        officePhone: event.officePhone,
        businessEmail: event.businessEmail,
        businessWebsite: event.businessWebsite,
      );
      emit(BusinessDetailsLoaded(updatedData));
    } catch (e) {
      emit(BusinessDetailsError(state.data, 'Failed to update contact details: $e'));
    }
  }

  /// Handle UpdateEmergencyService event
  Future<void> _onUpdateEmergencyService(
    UpdateEmergencyService event,
    Emitter<BusinessDetailsState> emit,
  ) async {
    try {
      final updatedData = state.data.copyWith(
        providesEmergencyService: event.providesEmergencyService,
        emergencyPhoneNumber: event.emergencyPhoneNumber,
      );
      emit(BusinessDetailsLoaded(updatedData));
    } catch (e) {
      emit(BusinessDetailsError(state.data, 'Failed to update emergency service: $e'));
    }
  }

  /// Handle UpdateAboutSection event
  Future<void> _onUpdateAboutSection(
    UpdateAboutSection event,
    Emitter<BusinessDetailsState> emit,
  ) async {
    try {
      final updatedData = state.data.copyWith(
        yearOfEstablishment: event.yearOfEstablishment,
        numberOfEmployees: event.numberOfEmployees,
        worksWithOtherBusiness: event.worksWithOtherBusiness,
        businessDescription: event.businessDescription,
      );
      emit(BusinessDetailsLoaded(updatedData));
    } catch (e) {
      emit(BusinessDetailsError(state.data, 'Failed to update about section: $e'));
    }
  }

  /// Handle UpdateBasicInfo event
  Future<void> _onUpdateBasicInfo(
    UpdateBasicInfo event,
    Emitter<BusinessDetailsState> emit,
  ) async {
    try {
      final updatedData = state.data.copyWith(
        contactName: event.contactName,
        businessName: event.businessName,
      );
      emit(BusinessDetailsLoaded(updatedData));
    } catch (e) {
      emit(BusinessDetailsError(state.data, 'Failed to update basic info: $e'));
    }
  }

  /// Handle UpdateLocation event
  Future<void> _onUpdateLocation(
    UpdateLocation event,
    Emitter<BusinessDetailsState> emit,
  ) async {
    try {
      final updatedData = state.data.copyWith(
        businessAddress: event.businessAddress,
        city: event.city,
        state: event.state,
        postalCode: event.postalCode,
      );
      emit(BusinessDetailsLoaded(updatedData));
    } catch (e) {
      emit(BusinessDetailsError(state.data, 'Failed to update location: $e'));
    }
  }

  /// Handle SaveBusinessDetails event
  Future<void> _onSaveDetails(
    SaveBusinessDetails event,
    Emitter<BusinessDetailsState> emit,
  ) async {
    try {
      emit(BusinessDetailsSaving(state.data));

      final prefs = await SharedPreferences.getInstance();
      
      // Save all fields
      if (state.data.logoPath != null) {
        await prefs.setString(_logoPathKey, state.data.logoPath!);
      } else {
        await prefs.remove(_logoPathKey);
      }
      
      await _saveIfNotNull(prefs, _contactNameKey, state.data.contactName);
      await _saveIfNotNull(prefs, _businessNameKey, state.data.businessName);
      await _saveIfNotNull(prefs, _businessAddressKey, state.data.businessAddress);
      await _saveIfNotNull(prefs, _cityKey, state.data.city);
      await _saveIfNotNull(prefs, _stateKey, state.data.state);
      await _saveIfNotNull(prefs, _postalCodeKey, state.data.postalCode);
      await _saveIfNotNull(prefs, _businessPhoneKey, state.data.businessPhone);
      await _saveIfNotNull(prefs, _officePhoneKey, state.data.officePhone);
      await _saveIfNotNull(prefs, _businessEmailKey, state.data.businessEmail);
      await _saveIfNotNull(prefs, _businessWebsiteKey, state.data.businessWebsite);
      await prefs.setBool(_providesEmergencyServiceKey, state.data.providesEmergencyService);
      await _saveIfNotNull(prefs, _emergencyPhoneKey, state.data.emergencyPhoneNumber);
      await _saveIfNotNull(prefs, _yearEstablishedKey, state.data.yearOfEstablishment);
      await _saveIfNotNull(prefs, _numberOfEmployeesKey, state.data.numberOfEmployees);
      await prefs.setBool(_worksWithOtherBusinessKey, state.data.worksWithOtherBusiness);
      await _saveIfNotNull(prefs, _businessDescriptionKey, state.data.businessDescription);

      emit(BusinessDetailsSaved(state.data));
      
      // Return to loaded state after a short delay
      await Future.delayed(const Duration(milliseconds: 500));
      emit(BusinessDetailsLoaded(state.data));
    } catch (e) {
      emit(BusinessDetailsError(state.data, 'Failed to save business details: $e'));
    }
  }

  Future<void> _saveIfNotNull(
    SharedPreferences prefs,
    String key,
    String? value,
  ) async {
    if (value != null && value.isNotEmpty) {
      await prefs.setString(key, value);
    } else {
      await prefs.remove(key);
    }
  }
}