import 'package:equatable/equatable.dart';

/// Job Settings data model
class JobSettingsData extends Equatable {
  final String prefix;
  final String nextNumber;

  const JobSettingsData({
    this.prefix = 'JOB',
    this.nextNumber = '00001',
  });

  JobSettingsData copyWith({
    String? prefix,
    String? nextNumber,
  }) {
    return JobSettingsData(
      prefix: prefix ?? this.prefix,
      nextNumber: nextNumber ?? this.nextNumber,
    );
  }

  @override
  List<Object?> get props => [prefix, nextNumber];
}

/// Base state for Job Settings
abstract class JobSettingsState extends Equatable {
  final JobSettingsData data;

  const JobSettingsState({
    this.data = const JobSettingsData(),
  });

  @override
  List<Object?> get props => [data];
}

/// Initial state
class JobSettingsInitial extends JobSettingsState {
  const JobSettingsInitial() : super();
}

/// Loading state
class JobSettingsLoading extends JobSettingsState {
  const JobSettingsLoading({super.data});
}

/// Loaded state
class JobSettingsLoaded extends JobSettingsState {
  const JobSettingsLoaded({required super.data});
}

/// Saving state
class JobSettingsSaving extends JobSettingsState {
  const JobSettingsSaving({required super.data});
}

/// Saved state
class JobSettingsSaved extends JobSettingsState {
  const JobSettingsSaved({required super.data});
}

/// Error state
class JobSettingsError extends JobSettingsState {
  final String message;

  const JobSettingsError({
    required this.message,
    required super.data,
  });

  @override
  List<Object?> get props => [message, data];
}