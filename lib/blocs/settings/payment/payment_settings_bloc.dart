import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'payment_settings_event.dart';
import 'payment_settings_state.dart';

/// Payment Settings BLoC
class PaymentSettingsBloc
    extends Bloc<PaymentSettingsEvent, PaymentSettingsState> {
  PaymentSettingsBloc() : super(const PaymentSettingsInitial()) {
    on<LoadPaymentSettings>(_onLoad);
    on<SetupConverge>(_onSetupConverge);
    on<DisconnectConverge>(_onDisconnectConverge);
    on<SavePaymentSettings>(_onSave);
  }

  /// Load payment settings from SharedPreferences
  Future<void> _onLoad(
    LoadPaymentSettings event,
    Emitter<PaymentSettingsState> emit,
  ) async {
    emit(PaymentSettingsLoading(data: state.data));

    try {
      final prefs = await SharedPreferences.getInstance();

      final isConvergeConnected =
          prefs.getBool('payment_converge_connected') ?? false;
      final merchantId = prefs.getString('payment_merchant_id') ?? '';
      final apiKey = prefs.getString('payment_api_key') ?? '';

      final data = PaymentSettingsData(
        isConvergeConnected: isConvergeConnected,
        merchantId: merchantId,
        apiKey: apiKey,
      );

      emit(PaymentSettingsLoaded(data: data));
    } catch (e) {
      emit(PaymentSettingsError(
        data: state.data,
        message: 'Failed to load payment settings: ${e.toString()}',
      ));
    }
  }

  /// Setup Converge payment gateway
  Future<void> _onSetupConverge(
    SetupConverge event,
    Emitter<PaymentSettingsState> emit,
  ) async {
    emit(PaymentSettingsSaving(data: state.data));

    try {
      // Simulate API call to verify credentials
      await Future.delayed(const Duration(seconds: 1));

      // In real app, verify credentials with Converge API here
      // final isValid = await _convergeService.verifyCredentials(
      //   merchantId: event.merchantId,
      //   apiKey: event.apiKey,
      // );

      // For now, assume credentials are valid
      final updatedData = state.data.copyWith(
        isConvergeConnected: true,
        merchantId: event.merchantId,
        apiKey: event.apiKey,
      );

      // Save to SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('payment_converge_connected', true);
      await prefs.setString('payment_merchant_id', event.merchantId);
      await prefs.setString('payment_api_key', event.apiKey);

      emit(PaymentSettingsSaved(data: updatedData));
      
      // Return to loaded state
      emit(PaymentSettingsLoaded(data: updatedData));
    } catch (e) {
      emit(PaymentSettingsError(
        data: state.data,
        message: 'Failed to setup Converge: ${e.toString()}',
      ));
    }
  }

  /// Disconnect Converge payment gateway
  Future<void> _onDisconnectConverge(
    DisconnectConverge event,
    Emitter<PaymentSettingsState> emit,
  ) async {
    emit(PaymentSettingsSaving(data: state.data));

    try {
      // Clear connection data
      final updatedData = state.data.copyWith(
        isConvergeConnected: false,
        merchantId: '',
        apiKey: '',
      );

      // Remove from SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('payment_converge_connected');
      await prefs.remove('payment_merchant_id');
      await prefs.remove('payment_api_key');

      emit(PaymentSettingsSaved(data: updatedData));
      
      // Return to loaded state
      emit(PaymentSettingsLoaded(data: updatedData));
    } catch (e) {
      emit(PaymentSettingsError(
        data: state.data,
        message: 'Failed to disconnect Converge: ${e.toString()}',
      ));
    }
  }

  /// Save payment settings
  Future<void> _onSave(
    SavePaymentSettings event,
    Emitter<PaymentSettingsState> emit,
  ) async {
    emit(PaymentSettingsSaving(data: state.data));

    try {
      final prefs = await SharedPreferences.getInstance();

      await prefs.setBool(
          'payment_converge_connected', state.data.isConvergeConnected);
      await prefs.setString('payment_merchant_id', state.data.merchantId);
      await prefs.setString('payment_api_key', state.data.apiKey);

      emit(PaymentSettingsSaved(data: state.data));
      
      // Return to loaded state after a brief moment
      await Future.delayed(const Duration(milliseconds: 500));
      emit(PaymentSettingsLoaded(data: state.data));
    } catch (e) {
      emit(PaymentSettingsError(
        data: state.data,
        message: 'Failed to save payment settings: ${e.toString()}',
      ));
    }
  }
}