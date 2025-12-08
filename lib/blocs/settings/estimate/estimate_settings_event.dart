import 'package:equatable/equatable.dart';

/// Base class for all estimate settings events
abstract class EstimateSettingsEvent extends Equatable {
  const EstimateSettingsEvent();

  @override
  List<Object?> get props => [];
}

/// Event to load saved estimate settings
class LoadEstimateSettings extends EstimateSettingsEvent {
  const LoadEstimateSettings();
}

/// Event to update estimate number prefix
class UpdateEstimatePrefix extends EstimateSettingsEvent {
  final String prefix;

  const UpdateEstimatePrefix(this.prefix);

  @override
  List<Object?> get props => [prefix];
}

/// Event to update next estimate number
class UpdateNextNumber extends EstimateSettingsEvent {
  final String number;

  const UpdateNextNumber(this.number);

  @override
  List<Object?> get props => [number];
}

/// Event to update expire period
class UpdateExpirePeriod extends EstimateSettingsEvent {
  final String period;

  const UpdateExpirePeriod(this.period);

  @override
  List<Object?> get props => [period];
}

/// Event to update default message
class UpdateDefaultMessage extends EstimateSettingsEvent {
  final String message;

  const UpdateDefaultMessage(this.message);

  @override
  List<Object?> get props => [message];
}

/// Event to update terms & conditions
class UpdateTermsConditions extends EstimateSettingsEvent {
  final String terms;

  const UpdateTermsConditions(this.terms);

  @override
  List<Object?> get props => [terms];
}

/// Event to toggle template hide options
class ToggleTemplateHideOption extends EstimateSettingsEvent {
  final String option;
  final bool value;

  const ToggleTemplateHideOption({
    required this.option,
    required this.value,
  });

  @override
  List<Object?> get props => [option, value];
}

/// Event to toggle capture e-signature
class ToggleCaptureSignature extends EstimateSettingsEvent {
  final bool value;

  const ToggleCaptureSignature(this.value);

  @override
  List<Object?> get props => [value];
}

/// Event to save all estimate settings
class SaveEstimateSettings extends EstimateSettingsEvent {
  const SaveEstimateSettings();
}