import 'package:equatable/equatable.dart';

/// Base event for Invoice Settings
abstract class InvoiceSettingsEvent extends Equatable {
  const InvoiceSettingsEvent();

  @override
  List<Object?> get props => [];
}

/// Load invoice settings
class LoadInvoiceSettings extends InvoiceSettingsEvent {
  const LoadInvoiceSettings();
}

/// Update invoice prefix
class UpdateInvoicePrefix extends InvoiceSettingsEvent {
  final String prefix;

  const UpdateInvoicePrefix(this.prefix);

  @override
  List<Object?> get props => [prefix];
}

/// Update next invoice number
class UpdateNextInvoiceNumber extends InvoiceSettingsEvent {
  final String number;

  const UpdateNextInvoiceNumber(this.number);

  @override
  List<Object?> get props => [number];
}

/// Update checks payable to
class UpdateChecksPayableTo extends InvoiceSettingsEvent {
  final String name;

  const UpdateChecksPayableTo(this.name);

  @override
  List<Object?> get props => [name];
}

/// Toggle payment methods
class ToggleAcceptCreditCard extends InvoiceSettingsEvent {
  final bool value;

  const ToggleAcceptCreditCard(this.value);

  @override
  List<Object?> get props => [value];
}

class ToggleAcceptCheck extends InvoiceSettingsEvent {
  final bool value;

  const ToggleAcceptCheck(this.value);

  @override
  List<Object?> get props => [value];
}

class ToggleAcceptCash extends InvoiceSettingsEvent {
  final bool value;

  const ToggleAcceptCash(this.value);

  @override
  List<Object?> get props => [value];
}

class ToggleAcceptDirectDeposit extends InvoiceSettingsEvent {
  final bool value;

  const ToggleAcceptDirectDeposit(this.value);

  @override
  List<Object?> get props => [value];
}

class ToggleAcceptCredit extends InvoiceSettingsEvent {
  final bool value;

  const ToggleAcceptCredit(this.value);

  @override
  List<Object?> get props => [value];
}

/// Toggle template options
class ToggleHideItemPrice extends InvoiceSettingsEvent {
  final bool value;

  const ToggleHideItemPrice(this.value);

  @override
  List<Object?> get props => [value];
}

class ToggleHideItemQuantity extends InvoiceSettingsEvent {
  final bool value;

  const ToggleHideItemQuantity(this.value);

  @override
  List<Object?> get props => [value];
}

class ToggleHideItemTax extends InvoiceSettingsEvent {
  final bool value;

  const ToggleHideItemTax(this.value);

  @override
  List<Object?> get props => [value];
}

class ToggleHideItemDiscount extends InvoiceSettingsEvent {
  final bool value;

  const ToggleHideItemDiscount(this.value);

  @override
  List<Object?> get props => [value];
}

class ToggleHideItemTotal extends InvoiceSettingsEvent {
  final bool value;

  const ToggleHideItemTotal(this.value);

  @override
  List<Object?> get props => [value];
}

class ToggleHideMmrInServiceInvoice extends InvoiceSettingsEvent {
  final bool value;

  const ToggleHideMmrInServiceInvoice(this.value);

  @override
  List<Object?> get props => [value];
}

class ToggleHideOtpInServiceInvoice extends InvoiceSettingsEvent {
  final bool value;

  const ToggleHideOtpInServiceInvoice(this.value);

  @override
  List<Object?> get props => [value];
}

/// Toggle tipping
class ToggleAcceptTip extends InvoiceSettingsEvent {
  final bool value;

  const ToggleAcceptTip(this.value);

  @override
  List<Object?> get props => [value];
}

/// Update due terms
class UpdateDueTerms extends InvoiceSettingsEvent {
  final String terms;

  const UpdateDueTerms(this.terms);

  @override
  List<Object?> get props => [terms];
}

/// Toggle capture signature
class ToggleInvoiceCaptureSignature extends InvoiceSettingsEvent {
  final bool value;

  const ToggleInvoiceCaptureSignature(this.value);

  @override
  List<Object?> get props => [value];
}

/// Toggle auto convert
class ToggleAutoConvertWorkOrder extends InvoiceSettingsEvent {
  final bool value;

  const ToggleAutoConvertWorkOrder(this.value);

  @override
  List<Object?> get props => [value];
}

/// Update default message
class UpdateInvoiceDefaultMessage extends InvoiceSettingsEvent {
  final String message;

  const UpdateInvoiceDefaultMessage(this.message);

  @override
  List<Object?> get props => [message];
}

/// Update terms and conditions
class UpdateInvoiceTermsConditions extends InvoiceSettingsEvent {
  final String terms;

  const UpdateInvoiceTermsConditions(this.terms);

  @override
  List<Object?> get props => [terms];
}

/// Save invoice settings
class SaveInvoiceSettings extends InvoiceSettingsEvent {
  const SaveInvoiceSettings();
}