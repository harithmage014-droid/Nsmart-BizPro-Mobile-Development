import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'linked_accounts_event.dart';
import 'linked_accounts_state.dart';

/// BLoC that manages linked accounts
class LinkedAccountsBloc
    extends Bloc<LinkedAccountsEvent, LinkedAccountsState> {
  static const String _accountsKey = 'linked_accounts';

  LinkedAccountsBloc() : super(const LinkedAccountsInitial()) {
    on<LoadLinkedAccounts>(_onLoadAccounts);
    on<AddLinkedAccount>(_onAddAccount);
    on<RemoveLinkedAccount>(_onRemoveAccount);
    on<VerifyLinkedAccount>(_onVerifyAccount);
  }

  /// Handle LoadLinkedAccounts event
  Future<void> _onLoadAccounts(
    LoadLinkedAccounts event,
    Emitter<LinkedAccountsState> emit,
  ) async {
    try {
      emit(LinkedAccountsLoading(state.accounts));

      final prefs = await SharedPreferences.getInstance();
      final accountsJson = prefs.getString(_accountsKey);

      if (accountsJson != null) {
        final List<dynamic> accountsList = json.decode(accountsJson);
        final accounts = accountsList
            .map((json) => LinkedAccount.fromJson(json as Map<String, dynamic>))
            .toList();
        emit(LinkedAccountsLoaded(accounts));
      } else {
        emit(const LinkedAccountsLoaded([]));
      }
    } catch (e) {
      emit(LinkedAccountsError(state.accounts, 'Failed to load accounts: $e'));
    }
  }

  /// Handle AddLinkedAccount event
  Future<void> _onAddAccount(
    AddLinkedAccount event,
    Emitter<LinkedAccountsState> emit,
  ) async {
    try {
      emit(LinkedAccountAdding(state.accounts));

      final newAccount = LinkedAccount(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        businessName: event.businessName,
        email: event.email,
        isVerified: true, // Auto-verify for now
        dateAdded: DateTime.now(),
      );

      final updatedAccounts = [...state.accounts, newAccount];
      await _saveAccounts(updatedAccounts);

      emit(LinkedAccountAdded(updatedAccounts));

      // Return to loaded state after a short delay
      await Future.delayed(const Duration(milliseconds: 500));
      emit(LinkedAccountsLoaded(updatedAccounts));
    } catch (e) {
      emit(LinkedAccountsError(state.accounts, 'Failed to add account: $e'));
    }
  }

  /// Handle RemoveLinkedAccount event
  Future<void> _onRemoveAccount(
    RemoveLinkedAccount event,
    Emitter<LinkedAccountsState> emit,
  ) async {
    try {
      emit(LinkedAccountRemoving(state.accounts));

      final updatedAccounts =
          state.accounts.where((account) => account.id != event.accountId).toList();
      await _saveAccounts(updatedAccounts);

      emit(LinkedAccountRemoved(updatedAccounts));

      // Return to loaded state after a short delay
      await Future.delayed(const Duration(milliseconds: 500));
      emit(LinkedAccountsLoaded(updatedAccounts));
    } catch (e) {
      emit(LinkedAccountsError(
          state.accounts, 'Failed to remove account: $e'));
    }
  }

  /// Handle VerifyLinkedAccount event
  Future<void> _onVerifyAccount(
    VerifyLinkedAccount event,
    Emitter<LinkedAccountsState> emit,
  ) async {
    try {
      final updatedAccounts = state.accounts.map((account) {
        if (account.id == event.accountId) {
          return account.copyWith(isVerified: true);
        }
        return account;
      }).toList();

      await _saveAccounts(updatedAccounts);
      emit(LinkedAccountsLoaded(updatedAccounts));
    } catch (e) {
      emit(LinkedAccountsError(
          state.accounts, 'Failed to verify account: $e'));
    }
  }

  /// Save accounts to SharedPreferences
  Future<void> _saveAccounts(List<LinkedAccount> accounts) async {
    final prefs = await SharedPreferences.getInstance();
    final accountsJson =
        json.encode(accounts.map((account) => account.toJson()).toList());
    await prefs.setString(_accountsKey, accountsJson);
  }
}