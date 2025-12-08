import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'job_settings_event.dart';
import 'job_settings_state.dart';

/// BLoC for managing Job Settings
class JobSettingsBloc extends Bloc<JobSettingsEvent, JobSettingsState> {
  JobSettingsBloc() : super(const JobSettingsInitial()) {
    on<LoadJobSettings>(_onLoadSettings);
    on<UpdateJobPrefix>(_onUpdatePrefix);
    on<UpdateNextJobNumber>(_onUpdateNextNumber);
    on<SaveJobSettings>(_onSaveSettings);
  }

  // Load settings from SharedPreferences
  Future<void> _onLoadSettings(
    LoadJobSettings event,
    Emitter<JobSettingsState> emit,
  ) async {
    try {
      emit(JobSettingsLoading(data: state.data));

      final prefs = await SharedPreferences.getInstance();

      final prefix = prefs.getString('job_prefix') ?? 'JOB';
      final nextNumber = prefs.getString('job_next_number') ?? '00001';

      final data = JobSettingsData(
        prefix: prefix,
        nextNumber: nextNumber,
      );

      emit(JobSettingsLoaded(data: data));
    } catch (e) {
      emit(JobSettingsError(
        message: 'Failed to load job settings: $e',
        data: state.data,
      ));
    }
  }

  // Update prefix
  void _onUpdatePrefix(
    UpdateJobPrefix event,
    Emitter<JobSettingsState> emit,
  ) {
    final updatedData = state.data.copyWith(prefix: event.prefix);
    emit(JobSettingsLoaded(data: updatedData));
  }

  // Update next number
  void _onUpdateNextNumber(
    UpdateNextJobNumber event,
    Emitter<JobSettingsState> emit,
  ) {
    final updatedData = state.data.copyWith(nextNumber: event.number);
    emit(JobSettingsLoaded(data: updatedData));
  }

  // Save settings to SharedPreferences
  Future<void> _onSaveSettings(
    SaveJobSettings event,
    Emitter<JobSettingsState> emit,
  ) async {
    try {
      emit(JobSettingsSaving(data: state.data));

      final prefs = await SharedPreferences.getInstance();

      await prefs.setString('job_prefix', state.data.prefix);
      await prefs.setString('job_next_number', state.data.nextNumber);

      emit(JobSettingsSaved(data: state.data));

      // Return to loaded state after a brief delay
      await Future.delayed(const Duration(milliseconds: 500));
      emit(JobSettingsLoaded(data: state.data));
    } catch (e) {
      emit(JobSettingsError(
        message: 'Failed to save job settings: $e',
        data: state.data,
      ));
    }
  }
}