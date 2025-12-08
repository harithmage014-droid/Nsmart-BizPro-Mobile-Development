import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'invoice_settings_event.dart';
import 'invoice_settings_state.dart';

/// BLoC for managing Invoice Settings
class InvoiceSettingsBloc
    extends Bloc<InvoiceSettingsEvent, InvoiceSettingsState> {
  InvoiceSettingsBloc() : super(const InvoiceSettingsInitial()) {
    on<LoadInvoiceSettings>(_onLoadSettings);
    on<UpdateInvoicePrefix>(_onUpdatePrefix);
    on<UpdateNextInvoiceNumber>(_onUpdateNextNumber);
    on<UpdateChecksPayableTo>(_onUpdateChecksPayableTo);
    on<ToggleAcceptCreditCard>(_onToggleAcceptCreditCard);
    on<ToggleAcceptCheck>(_onToggleAcceptCheck);
    on<ToggleAcceptCash>(_onToggleAcceptCash);
    on<ToggleAcceptDirectDeposit>(_onToggleAcceptDirectDeposit);
    on<ToggleAcceptCredit>(_onToggleAcceptCredit);
    on<ToggleHideItemPrice>(_onToggleHideItemPrice);
    on<ToggleHideItemQuantity>(_onToggleHideItemQuantity);
    on<ToggleHideItemTax>(_onToggleHideItemTax);
    on<ToggleHideItemDiscount>(_onToggleHideItemDiscount);
    on<ToggleHideItemTotal>(_onToggleHideItemTotal);
    on<ToggleHideMmrInServiceInvoice>(_onToggleHideMmrInServiceInvoice);
    on<ToggleHideOtpInServiceInvoice>(_onToggleHideOtpInServiceInvoice);
    on<ToggleAcceptTip>(_onToggleAcceptTip);
    on<UpdateDueTerms>(_onUpdateDueTerms);
    on<ToggleInvoiceCaptureSignature>(_onToggleInvoiceCaptureSignature);
    on<ToggleAutoConvertWorkOrder>(_onToggleAutoConvertWorkOrder);
    on<UpdateInvoiceDefaultMessage>(_onUpdateInvoiceDefaultMessage);
    on<UpdateInvoiceTermsConditions>(_onUpdateInvoiceTermsConditions);
    on<SaveInvoiceSettings>(_onSaveSettings);
  }

  // Load settings from SharedPreferences
  Future<void> _onLoadSettings(
    LoadInvoiceSettings event,
    Emitter<InvoiceSettingsState> emit,
  ) async {
    try {
      emit(InvoiceSettingsLoading(data: state.data));

      final prefs = await SharedPreferences.getInstance();

      final data = InvoiceSettingsData(
        prefix: prefs.getString('invoice_prefix') ?? 'INV-',
        nextNumber: prefs.getString('invoice_next_number') ?? '00001',
        checksPayableTo: prefs.getString('invoice_checks_payable_to') ?? '',
        acceptCreditCard:
            prefs.getBool('invoice_accept_credit_card') ?? true,
        acceptCheck: prefs.getBool('invoice_accept_check') ?? true,
        acceptCash: prefs.getBool('invoice_accept_cash') ?? true,
        acceptDirectDeposit:
            prefs.getBool('invoice_accept_direct_deposit') ?? true,
        acceptCredit: prefs.getBool('invoice_accept_credit') ?? false,
        hideItemPrice: prefs.getBool('invoice_hide_item_price') ?? false,
        hideItemQuantity:
            prefs.getBool('invoice_hide_item_quantity') ?? false,
        hideItemTax: prefs.getBool('invoice_hide_item_tax') ?? false,
        hideItemDiscount:
            prefs.getBool('invoice_hide_item_discount') ?? false,
        hideItemTotal: prefs.getBool('invoice_hide_item_total') ?? false,
        hideMmrInServiceInvoice:
            prefs.getBool('invoice_hide_mmr_in_service') ?? true,
        hideOtpInServiceInvoice:
            prefs.getBool('invoice_hide_otp_in_service') ?? true,
        acceptTip: prefs.getBool('invoice_accept_tip') ?? true,
        dueTerms: prefs.getString('invoice_due_terms') ?? 'Due on receipt',
        captureSignature:
            prefs.getBool('invoice_capture_signature') ?? true,
        autoConvertWorkOrder:
            prefs.getBool('invoice_auto_convert_work_order') ?? true,
        defaultMessage: prefs.getString('invoice_default_message') ??
            'Thank you for your business.',
        termsConditions:
            prefs.getString('invoice_terms_conditions') ?? '',
      );

      emit(InvoiceSettingsLoaded(data: data));
    } catch (e) {
      emit(InvoiceSettingsError(
        message: 'Failed to load invoice settings: $e',
        data: state.data,
      ));
    }
  }

  // Update prefix
  void _onUpdatePrefix(
    UpdateInvoicePrefix event,
    Emitter<InvoiceSettingsState> emit,
  ) {
    final updatedData = state.data.copyWith(prefix: event.prefix);
    emit(InvoiceSettingsLoaded(data: updatedData));
  }

  // Update next number
  void _onUpdateNextNumber(
    UpdateNextInvoiceNumber event,
    Emitter<InvoiceSettingsState> emit,
  ) {
    final updatedData = state.data.copyWith(nextNumber: event.number);
    emit(InvoiceSettingsLoaded(data: updatedData));
  }

  // Update checks payable to
  void _onUpdateChecksPayableTo(
    UpdateChecksPayableTo event,
    Emitter<InvoiceSettingsState> emit,
  ) {
    final updatedData = state.data.copyWith(checksPayableTo: event.name);
    emit(InvoiceSettingsLoaded(data: updatedData));
  }

  // Toggle payment methods
  void _onToggleAcceptCreditCard(
    ToggleAcceptCreditCard event,
    Emitter<InvoiceSettingsState> emit,
  ) {
    final updatedData = state.data.copyWith(acceptCreditCard: event.value);
    emit(InvoiceSettingsLoaded(data: updatedData));
  }

  void _onToggleAcceptCheck(
    ToggleAcceptCheck event,
    Emitter<InvoiceSettingsState> emit,
  ) {
    final updatedData = state.data.copyWith(acceptCheck: event.value);
    emit(InvoiceSettingsLoaded(data: updatedData));
  }

  void _onToggleAcceptCash(
    ToggleAcceptCash event,
    Emitter<InvoiceSettingsState> emit,
  ) {
    final updatedData = state.data.copyWith(acceptCash: event.value);
    emit(InvoiceSettingsLoaded(data: updatedData));
  }

  void _onToggleAcceptDirectDeposit(
    ToggleAcceptDirectDeposit event,
    Emitter<InvoiceSettingsState> emit,
  ) {
    final updatedData = state.data.copyWith(acceptDirectDeposit: event.value);
    emit(InvoiceSettingsLoaded(data: updatedData));
  }

  void _onToggleAcceptCredit(
    ToggleAcceptCredit event,
    Emitter<InvoiceSettingsState> emit,
  ) {
    final updatedData = state.data.copyWith(acceptCredit: event.value);
    emit(InvoiceSettingsLoaded(data: updatedData));
  }

  // Toggle template options
  void _onToggleHideItemPrice(
    ToggleHideItemPrice event,
    Emitter<InvoiceSettingsState> emit,
  ) {
    final updatedData = state.data.copyWith(hideItemPrice: event.value);
    emit(InvoiceSettingsLoaded(data: updatedData));
  }

  void _onToggleHideItemQuantity(
    ToggleHideItemQuantity event,
    Emitter<InvoiceSettingsState> emit,
  ) {
    final updatedData = state.data.copyWith(hideItemQuantity: event.value);
    emit(InvoiceSettingsLoaded(data: updatedData));
  }

  void _onToggleHideItemTax(
    ToggleHideItemTax event,
    Emitter<InvoiceSettingsState> emit,
  ) {
    final updatedData = state.data.copyWith(hideItemTax: event.value);
    emit(InvoiceSettingsLoaded(data: updatedData));
  }

  void _onToggleHideItemDiscount(
    ToggleHideItemDiscount event,
    Emitter<InvoiceSettingsState> emit,
  ) {
    final updatedData = state.data.copyWith(hideItemDiscount: event.value);
    emit(InvoiceSettingsLoaded(data: updatedData));
  }

  void _onToggleHideItemTotal(
    ToggleHideItemTotal event,
    Emitter<InvoiceSettingsState> emit,
  ) {
    final updatedData = state.data.copyWith(hideItemTotal: event.value);
    emit(InvoiceSettingsLoaded(data: updatedData));
  }

  void _onToggleHideMmrInServiceInvoice(
    ToggleHideMmrInServiceInvoice event,
    Emitter<InvoiceSettingsState> emit,
  ) {
    final updatedData =
        state.data.copyWith(hideMmrInServiceInvoice: event.value);
    emit(InvoiceSettingsLoaded(data: updatedData));
  }

  void _onToggleHideOtpInServiceInvoice(
    ToggleHideOtpInServiceInvoice event,
    Emitter<InvoiceSettingsState> emit,
  ) {
    final updatedData =
        state.data.copyWith(hideOtpInServiceInvoice: event.value);
    emit(InvoiceSettingsLoaded(data: updatedData));
  }

  // Toggle tipping
  void _onToggleAcceptTip(
    ToggleAcceptTip event,
    Emitter<InvoiceSettingsState> emit,
  ) {
    final updatedData = state.data.copyWith(acceptTip: event.value);
    emit(InvoiceSettingsLoaded(data: updatedData));
  }

  // Update due terms
  void _onUpdateDueTerms(
    UpdateDueTerms event,
    Emitter<InvoiceSettingsState> emit,
  ) {
    final updatedData = state.data.copyWith(dueTerms: event.terms);
    emit(InvoiceSettingsLoaded(data: updatedData));
  }

  // Toggle capture signature
  void _onToggleInvoiceCaptureSignature(
    ToggleInvoiceCaptureSignature event,
    Emitter<InvoiceSettingsState> emit,
  ) {
    final updatedData = state.data.copyWith(captureSignature: event.value);
    emit(InvoiceSettingsLoaded(data: updatedData));
  }

  // Toggle auto convert
  void _onToggleAutoConvertWorkOrder(
    ToggleAutoConvertWorkOrder event,
    Emitter<InvoiceSettingsState> emit,
  ) {
    final updatedData = state.data.copyWith(autoConvertWorkOrder: event.value);
    emit(InvoiceSettingsLoaded(data: updatedData));
  }

  // Update default message
  void _onUpdateInvoiceDefaultMessage(
    UpdateInvoiceDefaultMessage event,
    Emitter<InvoiceSettingsState> emit,
  ) {
    final updatedData = state.data.copyWith(defaultMessage: event.message);
    emit(InvoiceSettingsLoaded(data: updatedData));
  }

  // Update terms and conditions
  void _onUpdateInvoiceTermsConditions(
    UpdateInvoiceTermsConditions event,
    Emitter<InvoiceSettingsState> emit,
  ) {
    final updatedData = state.data.copyWith(termsConditions: event.terms);
    emit(InvoiceSettingsLoaded(data: updatedData));
  }

  // Save settings to SharedPreferences
  Future<void> _onSaveSettings(
    SaveInvoiceSettings event,
    Emitter<InvoiceSettingsState> emit,
  ) async {
    try {
      emit(InvoiceSettingsSaving(data: state.data));

      final prefs = await SharedPreferences.getInstance();

      await prefs.setString('invoice_prefix', state.data.prefix);
      await prefs.setString('invoice_next_number', state.data.nextNumber);
      await prefs.setString(
          'invoice_checks_payable_to', state.data.checksPayableTo);
      await prefs.setBool(
          'invoice_accept_credit_card', state.data.acceptCreditCard);
      await prefs.setBool('invoice_accept_check', state.data.acceptCheck);
      await prefs.setBool('invoice_accept_cash', state.data.acceptCash);
      await prefs.setBool(
          'invoice_accept_direct_deposit', state.data.acceptDirectDeposit);
      await prefs.setBool('invoice_accept_credit', state.data.acceptCredit);
      await prefs.setBool(
          'invoice_hide_item_price', state.data.hideItemPrice);
      await prefs.setBool(
          'invoice_hide_item_quantity', state.data.hideItemQuantity);
      await prefs.setBool('invoice_hide_item_tax', state.data.hideItemTax);
      await prefs.setBool(
          'invoice_hide_item_discount', state.data.hideItemDiscount);
      await prefs.setBool(
          'invoice_hide_item_total', state.data.hideItemTotal);
      await prefs.setBool(
          'invoice_hide_mmr_in_service', state.data.hideMmrInServiceInvoice);
      await prefs.setBool(
          'invoice_hide_otp_in_service', state.data.hideOtpInServiceInvoice);
      await prefs.setBool('invoice_accept_tip', state.data.acceptTip);
      await prefs.setString('invoice_due_terms', state.data.dueTerms);
      await prefs.setBool(
          'invoice_capture_signature', state.data.captureSignature);
      await prefs.setBool(
          'invoice_auto_convert_work_order', state.data.autoConvertWorkOrder);
      await prefs.setString(
          'invoice_default_message', state.data.defaultMessage);
      await prefs.setString(
          'invoice_terms_conditions', state.data.termsConditions);

      emit(InvoiceSettingsSaved(data: state.data));

      // Return to loaded state after a brief delay
      await Future.delayed(const Duration(milliseconds: 500));
      emit(InvoiceSettingsLoaded(data: state.data));
    } catch (e) {
      emit(InvoiceSettingsError(
        message: 'Failed to save invoice settings: $e',
        data: state.data,
      ));
    }
  }
}