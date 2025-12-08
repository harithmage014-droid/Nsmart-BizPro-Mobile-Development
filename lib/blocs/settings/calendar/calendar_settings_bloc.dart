import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'calendar_settings_event.dart';
import 'calendar_settings_state.dart';

/// BLoC that manages calendar settings
class CalendarSettingsBloc
    extends Bloc<CalendarSettingsEvent, CalendarSettingsState> {
  static const String _timezoneKey = 'calendar_timezone';
  static const String _timeIntervalKey = 'calendar_time_interval';
  static const String _defaultViewKey = 'calendar_default_view';
  static const String _weekStartDayKey = 'calendar_week_start_day';
  static const String _dayStartTimeKey = 'calendar_day_start_time';
  static const String _dayEndTimeKey = 'calendar_day_end_time';
  static const String _calendarAccountKey = 'calendar_account';
  static const String _defaultTabKey = 'calendar_default_tab';
  static const String _showCustomerNameKey = 'show_customer_name';
  static const String _showJobAddressKey = 'show_job_address';
  static const String _showPriceKey = 'show_price';
  static const String _showUrlLinksKey = 'show_url_links';
  static const String _autoAddAppointmentsKey = 'auto_add_appointments';
  static const String _autoAddJobsKey = 'auto_add_jobs';
  static const String _autoAddEventsKey = 'auto_add_events';
  static const String _autoAddServiceTicketsKey = 'auto_add_service_tickets';

  CalendarSettingsBloc() : super(const CalendarSettingsInitial()) {
    on<LoadCalendarSettings>(_onLoadSettings);
    on<UpdateTimezone>(_onUpdateTimezone);
    on<UpdateTimeInterval>(_onUpdateTimeInterval);
    on<UpdateDefaultView>(_onUpdateDefaultView);
    on<UpdateWeekStartDay>(_onUpdateWeekStartDay);
    on<UpdateDayStartTime>(_onUpdateDayStartTime);
    on<UpdateDayEndTime>(_onUpdateDayEndTime);
    on<UpdateCalendarAccount>(_onUpdateCalendarAccount);
    on<UpdateDefaultTab>(_onUpdateDefaultTab);
    on<ToggleEventDisplayOption>(_onToggleEventDisplayOption);
    on<ToggleAutoAddOption>(_onToggleAutoAddOption);
    on<SaveCalendarSettings>(_onSaveSettings);
  }

  /// Handle LoadCalendarSettings event
  Future<void> _onLoadSettings(
    LoadCalendarSettings event,
    Emitter<CalendarSettingsState> emit,
  ) async {
    try {
      emit(CalendarSettingsLoading(state.data));

      final prefs = await SharedPreferences.getInstance();

      final data = CalendarSettingsData(
        timezone: prefs.getString(_timezoneKey) ?? 'America/Chicago',
        timeInterval: prefs.getString(_timeIntervalKey) ?? '2 hours',
        defaultView: prefs.getString(_defaultViewKey) ?? 'Week',
        weekStartDay: prefs.getString(_weekStartDayKey) ?? 'Sunday',
        dayStartTime: prefs.getString(_dayStartTimeKey) ?? '08:00 AM',
        dayEndTime: prefs.getString(_dayEndTimeKey) ?? '05:00 PM',
        calendarAccount: prefs.getString(_calendarAccountKey) ??
            'GMail/GSuite - Connected',
        defaultTab: prefs.getString(_defaultTabKey) ?? 'Month',
        showCustomerName: prefs.getBool(_showCustomerNameKey) ?? true,
        showJobAddress: prefs.getBool(_showJobAddressKey) ?? true,
        showPrice: prefs.getBool(_showPriceKey) ?? true,
        showUrlLinks: prefs.getBool(_showUrlLinksKey) ?? true,
        autoAddAppointments: prefs.getBool(_autoAddAppointmentsKey) ?? true,
        autoAddJobs: prefs.getBool(_autoAddJobsKey) ?? true,
        autoAddEvents: prefs.getBool(_autoAddEventsKey) ?? true,
        autoAddServiceTickets:
            prefs.getBool(_autoAddServiceTicketsKey) ?? true,
      );

      emit(CalendarSettingsLoaded(data));
    } catch (e) {
      emit(CalendarSettingsError(
          state.data, 'Failed to load calendar settings: $e'));
    }
  }

  /// Handle UpdateTimezone event
  Future<void> _onUpdateTimezone(
    UpdateTimezone event,
    Emitter<CalendarSettingsState> emit,
  ) async {
    emit(CalendarSettingsLoaded(state.data.copyWith(timezone: event.timezone)));
  }

  /// Handle UpdateTimeInterval event
  Future<void> _onUpdateTimeInterval(
    UpdateTimeInterval event,
    Emitter<CalendarSettingsState> emit,
  ) async {
    emit(CalendarSettingsLoaded(
        state.data.copyWith(timeInterval: event.interval)));
  }

  /// Handle UpdateDefaultView event
  Future<void> _onUpdateDefaultView(
    UpdateDefaultView event,
    Emitter<CalendarSettingsState> emit,
  ) async {
    emit(CalendarSettingsLoaded(
        state.data.copyWith(defaultView: event.view)));
  }

  /// Handle UpdateWeekStartDay event
  Future<void> _onUpdateWeekStartDay(
    UpdateWeekStartDay event,
    Emitter<CalendarSettingsState> emit,
  ) async {
    emit(CalendarSettingsLoaded(
        state.data.copyWith(weekStartDay: event.day)));
  }

  /// Handle UpdateDayStartTime event
  Future<void> _onUpdateDayStartTime(
    UpdateDayStartTime event,
    Emitter<CalendarSettingsState> emit,
  ) async {
    emit(CalendarSettingsLoaded(
        state.data.copyWith(dayStartTime: event.time)));
  }

  /// Handle UpdateDayEndTime event
  Future<void> _onUpdateDayEndTime(
    UpdateDayEndTime event,
    Emitter<CalendarSettingsState> emit,
  ) async {
    emit(
        CalendarSettingsLoaded(state.data.copyWith(dayEndTime: event.time)));
  }

  /// Handle UpdateCalendarAccount event
  Future<void> _onUpdateCalendarAccount(
    UpdateCalendarAccount event,
    Emitter<CalendarSettingsState> emit,
  ) async {
    emit(CalendarSettingsLoaded(
        state.data.copyWith(calendarAccount: event.account)));
  }

  /// Handle UpdateDefaultTab event
  Future<void> _onUpdateDefaultTab(
    UpdateDefaultTab event,
    Emitter<CalendarSettingsState> emit,
  ) async {
    emit(CalendarSettingsLoaded(state.data.copyWith(defaultTab: event.tab)));
  }

  /// Handle ToggleEventDisplayOption event
  Future<void> _onToggleEventDisplayOption(
    ToggleEventDisplayOption event,
    Emitter<CalendarSettingsState> emit,
  ) async {
    CalendarSettingsData updatedData;
    switch (event.option) {
      case 'customerName':
        updatedData = state.data.copyWith(showCustomerName: event.value);
        break;
      case 'jobAddress':
        updatedData = state.data.copyWith(showJobAddress: event.value);
        break;
      case 'price':
        updatedData = state.data.copyWith(showPrice: event.value);
        break;
      case 'urlLinks':
        updatedData = state.data.copyWith(showUrlLinks: event.value);
        break;
      default:
        updatedData = state.data;
    }
    emit(CalendarSettingsLoaded(updatedData));
  }

  /// Handle ToggleAutoAddOption event
  Future<void> _onToggleAutoAddOption(
    ToggleAutoAddOption event,
    Emitter<CalendarSettingsState> emit,
  ) async {
    CalendarSettingsData updatedData;
    switch (event.module) {
      case 'appointments':
        updatedData = state.data.copyWith(autoAddAppointments: event.value);
        break;
      case 'jobs':
        updatedData = state.data.copyWith(autoAddJobs: event.value);
        break;
      case 'events':
        updatedData = state.data.copyWith(autoAddEvents: event.value);
        break;
      case 'serviceTickets':
        updatedData = state.data.copyWith(autoAddServiceTickets: event.value);
        break;
      default:
        updatedData = state.data;
    }
    emit(CalendarSettingsLoaded(updatedData));
  }

  /// Handle SaveCalendarSettings event
  Future<void> _onSaveSettings(
    SaveCalendarSettings event,
    Emitter<CalendarSettingsState> emit,
  ) async {
    try {
      emit(CalendarSettingsSaving(state.data));

      final prefs = await SharedPreferences.getInstance();

      await prefs.setString(_timezoneKey, state.data.timezone);
      await prefs.setString(_timeIntervalKey, state.data.timeInterval);
      await prefs.setString(_defaultViewKey, state.data.defaultView);
      await prefs.setString(_weekStartDayKey, state.data.weekStartDay);
      await prefs.setString(_dayStartTimeKey, state.data.dayStartTime);
      await prefs.setString(_dayEndTimeKey, state.data.dayEndTime);
      await prefs.setString(_calendarAccountKey, state.data.calendarAccount);
      await prefs.setString(_defaultTabKey, state.data.defaultTab);
      await prefs.setBool(_showCustomerNameKey, state.data.showCustomerName);
      await prefs.setBool(_showJobAddressKey, state.data.showJobAddress);
      await prefs.setBool(_showPriceKey, state.data.showPrice);
      await prefs.setBool(_showUrlLinksKey, state.data.showUrlLinks);
      await prefs.setBool(
          _autoAddAppointmentsKey, state.data.autoAddAppointments);
      await prefs.setBool(_autoAddJobsKey, state.data.autoAddJobs);
      await prefs.setBool(_autoAddEventsKey, state.data.autoAddEvents);
      await prefs.setBool(
          _autoAddServiceTicketsKey, state.data.autoAddServiceTickets);

      emit(CalendarSettingsSaved(state.data));

      // Return to loaded state after a short delay
      await Future.delayed(const Duration(milliseconds: 500));
      emit(CalendarSettingsLoaded(state.data));
    } catch (e) {
      emit(CalendarSettingsError(
          state.data, 'Failed to save calendar settings: $e'));
    }
  }
}