import 'package:equatable/equatable.dart';

/// Model class for estimate settings data
class EstimateSettingsData {
  // Estimate Number
  final String prefix;
  final String nextNumber;

  // Estimate Default Expire Period
  final String expirePeriod;

  // Capture E-Signature
  final bool captureSignature;

  // Estimate Template Hide Options
  final bool hideItemPrice;
  final bool hideItemQuantity;
  final bool hideItemTax;
  final bool hideItemDiscount;
  final bool hideItemTotal;
  final bool hideTotalAmount;

  // Estimate Default Message
  final String defaultMessage;

  // Estimate Terms & Conditions
  final String termsConditions;

  const EstimateSettingsData({
    this.prefix = 'EST-',
    this.nextNumber = '00119',
    this.expirePeriod = '4 weeks',
    this.captureSignature = true,
    this.hideItemPrice = true,
    this.hideItemQuantity = true,
    this.hideItemTax = true,
    this.hideItemDiscount = true,
    this.hideItemTotal = false,
    this.hideTotalAmount = false,
    this.defaultMessage =
        'I would be happy to have an opportunity to work with you.',
    this.termsConditions = '',
  });

  EstimateSettingsData copyWith({
    String? prefix,
    String? nextNumber,
    String? expirePeriod,
    bool? captureSignature,
    bool? hideItemPrice,
    bool? hideItemQuantity,
    bool? hideItemTax,
    bool? hideItemDiscount,
    bool? hideItemTotal,
    bool? hideTotalAmount,
    String? defaultMessage,
    String? termsConditions,
  }) {
    return EstimateSettingsData(
      prefix: prefix ?? this.prefix,
      nextNumber: nextNumber ?? this.nextNumber,
      expirePeriod: expirePeriod ?? this.expirePeriod,
      captureSignature: captureSignature ?? this.captureSignature,
      hideItemPrice: hideItemPrice ?? this.hideItemPrice,
      hideItemQuantity: hideItemQuantity ?? this.hideItemQuantity,
      hideItemTax: hideItemTax ?? this.hideItemTax,
      hideItemDiscount: hideItemDiscount ?? this.hideItemDiscount,
      hideItemTotal: hideItemTotal ?? this.hideItemTotal,
      hideTotalAmount: hideTotalAmount ?? this.hideTotalAmount,
      defaultMessage: defaultMessage ?? this.defaultMessage,
      termsConditions: termsConditions ?? this.termsConditions,
    );
  }
}

/// Base class for all estimate settings states
abstract class EstimateSettingsState extends Equatable {
  final EstimateSettingsData data;

  const EstimateSettingsState(this.data);

  @override
  List<Object?> get props => [
        data.prefix,
        data.nextNumber,
        data.expirePeriod,
        data.captureSignature,
        data.hideItemPrice,
        data.hideItemQuantity,
        data.hideItemTax,
        data.hideItemDiscount,
        data.hideItemTotal,
        data.hideTotalAmount,
        data.defaultMessage,
        data.termsConditions,
      ];
}

/// Initial state
class EstimateSettingsInitial extends EstimateSettingsState {
  const EstimateSettingsInitial() : super(const EstimateSettingsData());
}

/// State when settings are being loaded
class EstimateSettingsLoading extends EstimateSettingsState {
  const EstimateSettingsLoading(EstimateSettingsData data) : super(data);
}

/// State when settings have been successfully loaded/updated
class EstimateSettingsLoaded extends EstimateSettingsState {
  const EstimateSettingsLoaded(EstimateSettingsData data) : super(data);
}

/// State when saving
class EstimateSettingsSaving extends EstimateSettingsState {
  const EstimateSettingsSaving(EstimateSettingsData data) : super(data);
}

/// State when save is successful
class EstimateSettingsSaved extends EstimateSettingsState {
  const EstimateSettingsSaved(EstimateSettingsData data) : super(data);
}

/// State when an error occurs
class EstimateSettingsError extends EstimateSettingsState {
  final String message;

  const EstimateSettingsError(EstimateSettingsData data, this.message)
      : super(data);

  @override
  List<Object?> get props => [...super.props, message];
}