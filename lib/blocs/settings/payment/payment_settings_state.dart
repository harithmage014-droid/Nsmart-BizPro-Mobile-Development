import 'package:equatable/equatable.dart';

/// Payment Settings State
abstract class PaymentSettingsState extends Equatable {
  final PaymentSettingsData data;

  const PaymentSettingsState({
    required this.data,
  });

  @override
  List<Object?> get props => [data];
}

/// Initial state
class PaymentSettingsInitial extends PaymentSettingsState {
  const PaymentSettingsInitial()
      : super(
          data: const PaymentSettingsData(),
        );
}

/// Loading state
class PaymentSettingsLoading extends PaymentSettingsState {
  const PaymentSettingsLoading({required super.data});
}

/// Loaded state
class PaymentSettingsLoaded extends PaymentSettingsState {
  const PaymentSettingsLoaded({required super.data});
}

/// Saving state
class PaymentSettingsSaving extends PaymentSettingsState {
  const PaymentSettingsSaving({required super.data});
}

/// Saved state
class PaymentSettingsSaved extends PaymentSettingsState {
  const PaymentSettingsSaved({required super.data});
}

/// Error state
class PaymentSettingsError extends PaymentSettingsState {
  final String message;

  const PaymentSettingsError({
    required super.data,
    required this.message,
  });

  @override
  List<Object?> get props => [data, message];
}

/// Payment Settings Data Model
class PaymentSettingsData extends Equatable {
  final bool isConvergeConnected;
  final String merchantId;
  final String apiKey;

  const PaymentSettingsData({
    this.isConvergeConnected = false,
    this.merchantId = '',
    this.apiKey = '',
  });

  PaymentSettingsData copyWith({
    bool? isConvergeConnected,
    String? merchantId,
    String? apiKey,
  }) {
    return PaymentSettingsData(
      isConvergeConnected: isConvergeConnected ?? this.isConvergeConnected,
      merchantId: merchantId ?? this.merchantId,
      apiKey: apiKey ?? this.apiKey,
    );
  }

  @override
  List<Object?> get props => [
        isConvergeConnected,
        merchantId,
        apiKey,
      ];
}