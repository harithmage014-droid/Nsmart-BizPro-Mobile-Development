import 'package:equatable/equatable.dart';

/// Base event for Job Settings
abstract class JobSettingsEvent extends Equatable {
  const JobSettingsEvent();

  @override
  List<Object?> get props => [];
}

/// Load job settings
class LoadJobSettings extends JobSettingsEvent {
  const LoadJobSettings();
}

/// Update job prefix
class UpdateJobPrefix extends JobSettingsEvent {
  final String prefix;

  const UpdateJobPrefix(this.prefix);

  @override
  List<Object?> get props => [prefix];
}

/// Update next job number
class UpdateNextJobNumber extends JobSettingsEvent {
  final String number;

  const UpdateNextJobNumber(this.number);

  @override
  List<Object?> get props => [number];
}

/// Save job settings
class SaveJobSettings extends JobSettingsEvent {
  const SaveJobSettings();
}