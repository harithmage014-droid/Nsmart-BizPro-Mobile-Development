import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'work_order_settings_event.dart';
import 'work_order_settings_state.dart';

/// BLoC for managing Work Order Settings
class WorkOrderSettingsBloc
    extends Bloc<WorkOrderSettingsEvent, WorkOrderSettingsState> {
  WorkOrderSettingsBloc() : super(const WorkOrderSettingsInitial()) {
    on<LoadWorkOrderSettings>(_onLoadSettings);
    on<UpdateWorkOrderPrefix>(_onUpdatePrefix);
    on<UpdateNextWorkOrderNumber>(_onUpdateNextNumber);
    on<ToggleWorkOrderCaptureSignature>(_onToggleCaptureSignature);
    on<SaveWorkOrderSettings>(_onSaveSettings);
  }

  // Load settings from SharedPreferences
  Future<void> _onLoadSettings(
    LoadWorkOrderSettings event,
    Emitter<WorkOrderSettingsState> emit,
  ) async {
    try {
      emit(WorkOrderSettingsLoading(data: state.data));

      final prefs = await SharedPreferences.getInstance();

      final prefix = prefs.getString('work_order_prefix') ?? 'WO-';
      final nextNumber = prefs.getString('work_order_next_number') ?? '00001';
      final captureSignature =
          prefs.getBool('work_order_capture_signature') ?? false;

      final data = WorkOrderSettingsData(
        prefix: prefix,
        nextNumber: nextNumber,
        captureSignature: captureSignature,
      );

      emit(WorkOrderSettingsLoaded(data: data));
    } catch (e) {
      emit(WorkOrderSettingsError(
        message: 'Failed to load work order settings: $e',
        data: state.data,
      ));
    }
  }

  // Update prefix
  void _onUpdatePrefix(
    UpdateWorkOrderPrefix event,
    Emitter<WorkOrderSettingsState> emit,
  ) {
    final updatedData = state.data.copyWith(prefix: event.prefix);
    emit(WorkOrderSettingsLoaded(data: updatedData));
  }

  // Update next number
  void _onUpdateNextNumber(
    UpdateNextWorkOrderNumber event,
    Emitter<WorkOrderSettingsState> emit,
  ) {
    final updatedData = state.data.copyWith(nextNumber: event.number);
    emit(WorkOrderSettingsLoaded(data: updatedData));
  }

  // Toggle capture signature
  void _onToggleCaptureSignature(
    ToggleWorkOrderCaptureSignature event,
    Emitter<WorkOrderSettingsState> emit,
  ) {
    final updatedData = state.data.copyWith(captureSignature: event.value);
    emit(WorkOrderSettingsLoaded(data: updatedData));
  }

  // Save settings to SharedPreferences
  Future<void> _onSaveSettings(
    SaveWorkOrderSettings event,
    Emitter<WorkOrderSettingsState> emit,
  ) async {
    try {
      emit(WorkOrderSettingsSaving(data: state.data));

      final prefs = await SharedPreferences.getInstance();

      await prefs.setString('work_order_prefix', state.data.prefix);
      await prefs.setString('work_order_next_number', state.data.nextNumber);
      await prefs.setBool(
          'work_order_capture_signature', state.data.captureSignature);

      emit(WorkOrderSettingsSaved(data: state.data));

      // Return to loaded state after a brief delay
      await Future.delayed(const Duration(milliseconds: 500));
      emit(WorkOrderSettingsLoaded(data: state.data));
    } catch (e) {
      emit(WorkOrderSettingsError(
        message: 'Failed to save work order settings: $e',
        data: state.data,
      ));
    }
  }
}