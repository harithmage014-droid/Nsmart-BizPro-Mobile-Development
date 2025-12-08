import 'package:equatable/equatable.dart';

/// Work Order Settings data model
class WorkOrderSettingsData extends Equatable {
  final String prefix;
  final String nextNumber;
  final bool captureSignature;

  const WorkOrderSettingsData({
    this.prefix = 'WO-',
    this.nextNumber = '00001',
    this.captureSignature = false,
  });

  WorkOrderSettingsData copyWith({
    String? prefix,
    String? nextNumber,
    bool? captureSignature,
  }) {
    return WorkOrderSettingsData(
      prefix: prefix ?? this.prefix,
      nextNumber: nextNumber ?? this.nextNumber,
      captureSignature: captureSignature ?? this.captureSignature,
    );
  }

  @override
  List<Object?> get props => [prefix, nextNumber, captureSignature];
}

/// Base state for Work Order Settings
abstract class WorkOrderSettingsState extends Equatable {
  final WorkOrderSettingsData data;

  const WorkOrderSettingsState({
    this.data = const WorkOrderSettingsData(),
  });

  @override
  List<Object?> get props => [data];
}

/// Initial state
class WorkOrderSettingsInitial extends WorkOrderSettingsState {
  const WorkOrderSettingsInitial() : super();
}

/// Loading state
class WorkOrderSettingsLoading extends WorkOrderSettingsState {
  const WorkOrderSettingsLoading({super.data});
}

/// Loaded state
class WorkOrderSettingsLoaded extends WorkOrderSettingsState {
  const WorkOrderSettingsLoaded({required super.data});
}

/// Saving state
class WorkOrderSettingsSaving extends WorkOrderSettingsState {
  const WorkOrderSettingsSaving({required super.data});
}

/// Saved state
class WorkOrderSettingsSaved extends WorkOrderSettingsState {
  const WorkOrderSettingsSaved({required super.data});
}

/// Error state
class WorkOrderSettingsError extends WorkOrderSettingsState {
  final String message;

  const WorkOrderSettingsError({
    required this.message,
    required super.data,
  });

  @override
  List<Object?> get props => [message, data];
}