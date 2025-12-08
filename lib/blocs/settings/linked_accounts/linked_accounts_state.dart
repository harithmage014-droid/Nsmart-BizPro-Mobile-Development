import 'package:equatable/equatable.dart';

/// Model class for a linked account
class LinkedAccount {
  final String id;
  final String businessName;
  final String email;
  final bool isVerified;
  final DateTime dateAdded;

  const LinkedAccount({
    required this.id,
    required this.businessName,
    required this.email,
    this.isVerified = false,
    required this.dateAdded,
  });

  LinkedAccount copyWith({
    String? id,
    String? businessName,
    String? email,
    bool? isVerified,
    DateTime? dateAdded,
  }) {
    return LinkedAccount(
      id: id ?? this.id,
      businessName: businessName ?? this.businessName,
      email: email ?? this.email,
      isVerified: isVerified ?? this.isVerified,
      dateAdded: dateAdded ?? this.dateAdded,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'businessName': businessName,
      'email': email,
      'isVerified': isVerified,
      'dateAdded': dateAdded.toIso8601String(),
    };
  }

  factory LinkedAccount.fromJson(Map<String, dynamic> json) {
    return LinkedAccount(
      id: json['id'] as String,
      businessName: json['businessName'] as String,
      email: json['email'] as String,
      isVerified: json['isVerified'] as bool? ?? false,
      dateAdded: DateTime.parse(json['dateAdded'] as String),
    );
  }
}

/// Base class for all linked accounts states
abstract class LinkedAccountsState extends Equatable {
  final List<LinkedAccount> accounts;

  const LinkedAccountsState(this.accounts);

  @override
  List<Object?> get props => [accounts];
}

/// Initial state
class LinkedAccountsInitial extends LinkedAccountsState {
  const LinkedAccountsInitial() : super(const []);
}

/// State when accounts are being loaded
class LinkedAccountsLoading extends LinkedAccountsState {
  const LinkedAccountsLoading(List<LinkedAccount> accounts) : super(accounts);
}

/// State when accounts have been successfully loaded
class LinkedAccountsLoaded extends LinkedAccountsState {
  const LinkedAccountsLoaded(List<LinkedAccount> accounts) : super(accounts);
}

/// State when an account is being added
class LinkedAccountAdding extends LinkedAccountsState {
  const LinkedAccountAdding(List<LinkedAccount> accounts) : super(accounts);
}

/// State when an account has been added successfully
class LinkedAccountAdded extends LinkedAccountsState {
  const LinkedAccountAdded(List<LinkedAccount> accounts) : super(accounts);
}

/// State when an account is being removed
class LinkedAccountRemoving extends LinkedAccountsState {
  const LinkedAccountRemoving(List<LinkedAccount> accounts) : super(accounts);
}

/// State when an account has been removed successfully
class LinkedAccountRemoved extends LinkedAccountsState {
  const LinkedAccountRemoved(List<LinkedAccount> accounts) : super(accounts);
}

/// State when an error occurs
class LinkedAccountsError extends LinkedAccountsState {
  final String message;

  const LinkedAccountsError(List<LinkedAccount> accounts, this.message)
      : super(accounts);

  @override
  List<Object?> get props => [...super.props, message];
}