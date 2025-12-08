import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'estimate_settings_event.dart';
import 'estimate_settings_state.dart';

/// BLoC that manages estimate settings
class EstimateSettingsBloc
    extends Bloc<EstimateSettingsEvent, EstimateSettingsState> {
  static const String _prefixKey = 'estimate_prefix';
  static const String _nextNumberKey = 'estimate_next_number';
  static const String _expirePeriodKey = 'estimate_expire_period';
  static const String _captureSignatureKey = 'estimate_capture_signature';
  static const String _hideItemPriceKey = 'estimate_hide_item_price';
  static const String _hideItemQuantityKey = 'estimate_hide_item_quantity';
  static const String _hideItemTaxKey = 'estimate_hide_item_tax';
  static const String _hideItemDiscountKey = 'estimate_hide_item_discount';
  static const String _hideItemTotalKey = 'estimate_hide_item_total';
  static const String _hideTotalAmountKey = 'estimate_hide_total_amount';
  static const String _defaultMessageKey = 'estimate_default_message';
  static const String _termsConditionsKey = 'estimate_terms_conditions';

  EstimateSettingsBloc() : super(const EstimateSettingsInitial()) {
    on<LoadEstimateSettings>(_onLoadSettings);
    on<UpdateEstimatePrefix>(_onUpdatePrefix);
    on<UpdateNextNumber>(_onUpdateNextNumber);
    on<UpdateExpirePeriod>(_onUpdateExpirePeriod);
    on<UpdateDefaultMessage>(_onUpdateDefaultMessage);
    on<UpdateTermsConditions>(_onUpdateTermsConditions);
    on<ToggleTemplateHideOption>(_onToggleTemplateHideOption);
    on<ToggleCaptureSignature>(_onToggleCaptureSignature);
    on<SaveEstimateSettings>(_onSaveSettings);
  }

  /// Handle LoadEstimateSettings event
  Future<void> _onLoadSettings(
    LoadEstimateSettings event,
    Emitter<EstimateSettingsState> emit,
  ) async {
    try {
      emit(EstimateSettingsLoading(state.data));

      final prefs = await SharedPreferences.getInstance();

      final data = EstimateSettingsData(
        prefix: prefs.getString(_prefixKey) ?? 'EST-',
        nextNumber: prefs.getString(_nextNumberKey) ?? '00119',
        expirePeriod: prefs.getString(_expirePeriodKey) ?? '4 weeks',
        captureSignature: prefs.getBool(_captureSignatureKey) ?? true,
        hideItemPrice: prefs.getBool(_hideItemPriceKey) ?? true,
        hideItemQuantity: prefs.getBool(_hideItemQuantityKey) ?? true,
        hideItemTax: prefs.getBool(_hideItemTaxKey) ?? true,
        hideItemDiscount: prefs.getBool(_hideItemDiscountKey) ?? true,
        hideItemTotal: prefs.getBool(_hideItemTotalKey) ?? false,
        hideTotalAmount: prefs.getBool(_hideTotalAmountKey) ?? false,
        defaultMessage: prefs.getString(_defaultMessageKey) ??
            'I would be happy to have an opportunity to work with you.',
        termsConditions: prefs.getString(_termsConditionsKey) ?? '',
      );

      emit(EstimateSettingsLoaded(data));
    } catch (e) {
      emit(EstimateSettingsError(
          state.data, 'Failed to load estimate settings: $e'));
    }
  }

  /// Handle UpdateEstimatePrefix event
  Future<void> _onUpdatePrefix(
    UpdateEstimatePrefix event,
    Emitter<EstimateSettingsState> emit,
  ) async {
    emit(EstimateSettingsLoaded(state.data.copyWith(prefix: event.prefix)));
  }

  /// Handle UpdateNextNumber event
  Future<void> _onUpdateNextNumber(
    UpdateNextNumber event,
    Emitter<EstimateSettingsState> emit,
  ) async {
    emit(EstimateSettingsLoaded(
        state.data.copyWith(nextNumber: event.number)));
  }

  /// Handle UpdateExpirePeriod event
  Future<void> _onUpdateExpirePeriod(
    UpdateExpirePeriod event,
    Emitter<EstimateSettingsState> emit,
  ) async {
    emit(EstimateSettingsLoaded(
        state.data.copyWith(expirePeriod: event.period)));
  }

  /// Handle UpdateDefaultMessage event
  Future<void> _onUpdateDefaultMessage(
    UpdateDefaultMessage event,
    Emitter<EstimateSettingsState> emit,
  ) async {
    emit(EstimateSettingsLoaded(
        state.data.copyWith(defaultMessage: event.message)));
  }

  /// Handle UpdateTermsConditions event
  Future<void> _onUpdateTermsConditions(
    UpdateTermsConditions event,
    Emitter<EstimateSettingsState> emit,
  ) async {
    emit(EstimateSettingsLoaded(
        state.data.copyWith(termsConditions: event.terms)));
  }

  /// Handle ToggleTemplateHideOption event
  Future<void> _onToggleTemplateHideOption(
    ToggleTemplateHideOption event,
    Emitter<EstimateSettingsState> emit,
  ) async {
    EstimateSettingsData updatedData;
    switch (event.option) {
      case 'itemPrice':
        updatedData = state.data.copyWith(hideItemPrice: event.value);
        break;
      case 'itemQuantity':
        updatedData = state.data.copyWith(hideItemQuantity: event.value);
        break;
      case 'itemTax':
        updatedData = state.data.copyWith(hideItemTax: event.value);
        break;
      case 'itemDiscount':
        updatedData = state.data.copyWith(hideItemDiscount: event.value);
        break;
      case 'itemTotal':
        updatedData = state.data.copyWith(hideItemTotal: event.value);
        break;
      case 'totalAmount':
        updatedData = state.data.copyWith(hideTotalAmount: event.value);
        break;
      default:
        updatedData = state.data;
    }
    emit(EstimateSettingsLoaded(updatedData));
  }

  /// Handle ToggleCaptureSignature event
  Future<void> _onToggleCaptureSignature(
    ToggleCaptureSignature event,
    Emitter<EstimateSettingsState> emit,
  ) async {
    emit(EstimateSettingsLoaded(
        state.data.copyWith(captureSignature: event.value)));
  }

  /// Handle SaveEstimateSettings event
  Future<void> _onSaveSettings(
    SaveEstimateSettings event,
    Emitter<EstimateSettingsState> emit,
  ) async {
    try {
      emit(EstimateSettingsSaving(state.data));

      final prefs = await SharedPreferences.getInstance();

      await prefs.setString(_prefixKey, state.data.prefix);
      await prefs.setString(_nextNumberKey, state.data.nextNumber);
      await prefs.setString(_expirePeriodKey, state.data.expirePeriod);
      await prefs.setBool(_captureSignatureKey, state.data.captureSignature);
      await prefs.setBool(_hideItemPriceKey, state.data.hideItemPrice);
      await prefs.setBool(_hideItemQuantityKey, state.data.hideItemQuantity);
      await prefs.setBool(_hideItemTaxKey, state.data.hideItemTax);
      await prefs.setBool(_hideItemDiscountKey, state.data.hideItemDiscount);
      await prefs.setBool(_hideItemTotalKey, state.data.hideItemTotal);
      await prefs.setBool(_hideTotalAmountKey, state.data.hideTotalAmount);
      await prefs.setString(_defaultMessageKey, state.data.defaultMessage);
      await prefs.setString(_termsConditionsKey, state.data.termsConditions);

      emit(EstimateSettingsSaved(state.data));

      // Return to loaded state after a short delay
      await Future.delayed(const Duration(milliseconds: 500));
      emit(EstimateSettingsLoaded(state.data));
    } catch (e) {
      emit(EstimateSettingsError(
          state.data, 'Failed to save estimate settings: $e'));
    }
  }
}