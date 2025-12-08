import 'package:equatable/equatable.dart';

/// Invoice Settings data model
class InvoiceSettingsData extends Equatable {
  // Invoice Number
  final String prefix;
  final String nextNumber;

  // Checks Payable To
  final String checksPayableTo;

  // Payment Methods (5)
  final bool acceptCreditCard;
  final bool acceptCheck;
  final bool acceptCash;
  final bool acceptDirectDeposit;
  final bool acceptCredit;

  // Template Options (7)
  final bool hideItemPrice;
  final bool hideItemQuantity;
  final bool hideItemTax;
  final bool hideItemDiscount;
  final bool hideItemTotal;
  final bool hideMmrInServiceInvoice;
  final bool hideOtpInServiceInvoice;

  // Tipping
  final bool acceptTip;

  // Due Terms
  final String dueTerms;

  // E-Signature
  final bool captureSignature;

  // Auto Convert
  final bool autoConvertWorkOrder;

  // Messages
  final String defaultMessage;
  final String termsConditions;

  const InvoiceSettingsData({
    this.prefix = 'INV-',
    this.nextNumber = '00001',
    this.checksPayableTo = '',
    this.acceptCreditCard = true,
    this.acceptCheck = true,
    this.acceptCash = true,
    this.acceptDirectDeposit = true,
    this.acceptCredit = false,
    this.hideItemPrice = false,
    this.hideItemQuantity = false,
    this.hideItemTax = false,
    this.hideItemDiscount = false,
    this.hideItemTotal = false,
    this.hideMmrInServiceInvoice = true,
    this.hideOtpInServiceInvoice = true,
    this.acceptTip = true,
    this.dueTerms = 'Due on receipt',
    this.captureSignature = true,
    this.autoConvertWorkOrder = true,
    this.defaultMessage = 'Thank you for your business.',
    this.termsConditions = '',
  });

  InvoiceSettingsData copyWith({
    String? prefix,
    String? nextNumber,
    String? checksPayableTo,
    bool? acceptCreditCard,
    bool? acceptCheck,
    bool? acceptCash,
    bool? acceptDirectDeposit,
    bool? acceptCredit,
    bool? hideItemPrice,
    bool? hideItemQuantity,
    bool? hideItemTax,
    bool? hideItemDiscount,
    bool? hideItemTotal,
    bool? hideMmrInServiceInvoice,
    bool? hideOtpInServiceInvoice,
    bool? acceptTip,
    String? dueTerms,
    bool? captureSignature,
    bool? autoConvertWorkOrder,
    String? defaultMessage,
    String? termsConditions,
  }) {
    return InvoiceSettingsData(
      prefix: prefix ?? this.prefix,
      nextNumber: nextNumber ?? this.nextNumber,
      checksPayableTo: checksPayableTo ?? this.checksPayableTo,
      acceptCreditCard: acceptCreditCard ?? this.acceptCreditCard,
      acceptCheck: acceptCheck ?? this.acceptCheck,
      acceptCash: acceptCash ?? this.acceptCash,
      acceptDirectDeposit: acceptDirectDeposit ?? this.acceptDirectDeposit,
      acceptCredit: acceptCredit ?? this.acceptCredit,
      hideItemPrice: hideItemPrice ?? this.hideItemPrice,
      hideItemQuantity: hideItemQuantity ?? this.hideItemQuantity,
      hideItemTax: hideItemTax ?? this.hideItemTax,
      hideItemDiscount: hideItemDiscount ?? this.hideItemDiscount,
      hideItemTotal: hideItemTotal ?? this.hideItemTotal,
      hideMmrInServiceInvoice:
          hideMmrInServiceInvoice ?? this.hideMmrInServiceInvoice,
      hideOtpInServiceInvoice:
          hideOtpInServiceInvoice ?? this.hideOtpInServiceInvoice,
      acceptTip: acceptTip ?? this.acceptTip,
      dueTerms: dueTerms ?? this.dueTerms,
      captureSignature: captureSignature ?? this.captureSignature,
      autoConvertWorkOrder: autoConvertWorkOrder ?? this.autoConvertWorkOrder,
      defaultMessage: defaultMessage ?? this.defaultMessage,
      termsConditions: termsConditions ?? this.termsConditions,
    );
  }

  @override
  List<Object?> get props => [
        prefix,
        nextNumber,
        checksPayableTo,
        acceptCreditCard,
        acceptCheck,
        acceptCash,
        acceptDirectDeposit,
        acceptCredit,
        hideItemPrice,
        hideItemQuantity,
        hideItemTax,
        hideItemDiscount,
        hideItemTotal,
        hideMmrInServiceInvoice,
        hideOtpInServiceInvoice,
        acceptTip,
        dueTerms,
        captureSignature,
        autoConvertWorkOrder,
        defaultMessage,
        termsConditions,
      ];
}

/// Base state for Invoice Settings
abstract class InvoiceSettingsState extends Equatable {
  final InvoiceSettingsData data;

  const InvoiceSettingsState({
    this.data = const InvoiceSettingsData(),
  });

  @override
  List<Object?> get props => [data];
}

/// Initial state
class InvoiceSettingsInitial extends InvoiceSettingsState {
  const InvoiceSettingsInitial() : super();
}

/// Loading state
class InvoiceSettingsLoading extends InvoiceSettingsState {
  const InvoiceSettingsLoading({super.data});
}

/// Loaded state
class InvoiceSettingsLoaded extends InvoiceSettingsState {
  const InvoiceSettingsLoaded({required super.data});
}

/// Saving state
class InvoiceSettingsSaving extends InvoiceSettingsState {
  const InvoiceSettingsSaving({required super.data});
}

/// Saved state
class InvoiceSettingsSaved extends InvoiceSettingsState {
  const InvoiceSettingsSaved({required super.data});
}

/// Error state
class InvoiceSettingsError extends InvoiceSettingsState {
  final String message;

  const InvoiceSettingsError({
    required this.message,
    required super.data,
  });

  @override
  List<Object?> get props => [message, data];
}