import 'package:equatable/equatable.dart';

/// Payment Settings Events
abstract class PaymentSettingsEvent extends Equatable {
  const PaymentSettingsEvent();

  @override
  List<Object?> get props => [];
}

/// Load payment settings from storage
class LoadPaymentSettings extends PaymentSettingsEvent {
  const LoadPaymentSettings();
}

/// Setup Converge payment gateway
class SetupConverge extends PaymentSettingsEvent {
  final String merchantId;
  final String apiKey;

  const SetupConverge({
    required this.merchantId,
    required this.apiKey,
  });

  @override
  List<Object?> get props => [merchantId, apiKey];
}

/// Disconnect Converge payment gateway
class DisconnectConverge extends PaymentSettingsEvent {
  const DisconnectConverge();
}

/// Save payment settings
class SavePaymentSettings extends PaymentSettingsEvent {
  const SavePaymentSettings();
}