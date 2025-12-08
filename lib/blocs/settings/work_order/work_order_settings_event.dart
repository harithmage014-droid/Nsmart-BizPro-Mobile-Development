import 'package:equatable/equatable.dart';

/// Base event for Work Order Settings
abstract class WorkOrderSettingsEvent extends Equatable {
  const WorkOrderSettingsEvent();

  @override
  List<Object?> get props => [];
}

/// Load work order settings
class LoadWorkOrderSettings extends WorkOrderSettingsEvent {
  const LoadWorkOrderSettings();
}

/// Update work order prefix
class UpdateWorkOrderPrefix extends WorkOrderSettingsEvent {
  final String prefix;

  const UpdateWorkOrderPrefix(this.prefix);

  @override
  List<Object?> get props => [prefix];
}

/// Update next work order number
class UpdateNextWorkOrderNumber extends WorkOrderSettingsEvent {
  final String number;

  const UpdateNextWorkOrderNumber(this.number);

  @override
  List<Object?> get props => [number];
}

/// Toggle capture signature
class ToggleWorkOrderCaptureSignature extends WorkOrderSettingsEvent {
  final bool value;

  const ToggleWorkOrderCaptureSignature(this.value);

  @override
  List<Object?> get props => [value];
}

/// Save work order settings
class SaveWorkOrderSettings extends WorkOrderSettingsEvent {
  const SaveWorkOrderSettings();
}