import 'package:equatable/equatable.dart';

/// Base class for all linked accounts events
abstract class LinkedAccountsEvent extends Equatable {
  const LinkedAccountsEvent();

  @override
  List<Object?> get props => [];
}

/// Event to load saved linked accounts
class LoadLinkedAccounts extends LinkedAccountsEvent {
  const LoadLinkedAccounts();
}

/// Event to add a new linked account
class AddLinkedAccount extends LinkedAccountsEvent {
  final String businessName;
  final String email;

  const AddLinkedAccount({
    required this.businessName,
    required this.email,
  });

  @override
  List<Object?> get props => [businessName, email];
}

/// Event to remove a linked account
class RemoveLinkedAccount extends LinkedAccountsEvent {
  final String accountId;

  const RemoveLinkedAccount(this.accountId);

  @override
  List<Object?> get props => [accountId];
}

/// Event to verify an account
class VerifyLinkedAccount extends LinkedAccountsEvent {
  final String accountId;

  const VerifyLinkedAccount(this.accountId);

  @override
  List<Object?> get props => [accountId];
}