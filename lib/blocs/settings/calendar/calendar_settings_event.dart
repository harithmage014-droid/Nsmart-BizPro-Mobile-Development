import 'package:equatable/equatable.dart';

/// Base class for all calendar settings events
abstract class CalendarSettingsEvent extends Equatable {
  const CalendarSettingsEvent();

  @override
  List<Object?> get props => [];
}

/// Event to load saved calendar settings
class LoadCalendarSettings extends CalendarSettingsEvent {
  const LoadCalendarSettings();
}

/// Event to update timezone
class UpdateTimezone extends CalendarSettingsEvent {
  final String timezone;

  const UpdateTimezone(this.timezone);

  @override
  List<Object?> get props => [timezone];
}

/// Event to update time interval
class UpdateTimeInterval extends CalendarSettingsEvent {
  final String interval;

  const UpdateTimeInterval(this.interval);

  @override
  List<Object?> get props => [interval];
}

/// Event to update default view
class UpdateDefaultView extends CalendarSettingsEvent {
  final String view;

  const UpdateDefaultView(this.view);

  @override
  List<Object?> get props => [view];
}

/// Event to update week start day
class UpdateWeekStartDay extends CalendarSettingsEvent {
  final String day;

  const UpdateWeekStartDay(this.day);

  @override
  List<Object?> get props => [day];
}

/// Event to update day start time
class UpdateDayStartTime extends CalendarSettingsEvent {
  final String time;

  const UpdateDayStartTime(this.time);

  @override
  List<Object?> get props => [time];
}

/// Event to update day end time
class UpdateDayEndTime extends CalendarSettingsEvent {
  final String time;

  const UpdateDayEndTime(this.time);

  @override
  List<Object?> get props => [time];
}

/// Event to update calendar account
class UpdateCalendarAccount extends CalendarSettingsEvent {
  final String account;

  const UpdateCalendarAccount(this.account);

  @override
  List<Object?> get props => [account];
}

/// Event to update default tab
class UpdateDefaultTab extends CalendarSettingsEvent {
  final String tab;

  const UpdateDefaultTab(this.tab);

  @override
  List<Object?> get props => [tab];
}

/// Event to toggle event display option
class ToggleEventDisplayOption extends CalendarSettingsEvent {
  final String option;
  final bool value;

  const ToggleEventDisplayOption({
    required this.option,
    required this.value,
  });

  @override
  List<Object?> get props => [option, value];
}

/// Event to toggle auto add to Google Calendar option
class ToggleAutoAddOption extends CalendarSettingsEvent {
  final String module;
  final bool value;

  const ToggleAutoAddOption({
    required this.module,
    required this.value,
  });

  @override
  List<Object?> get props => [module, value];
}

/// Event to save all calendar settings
class SaveCalendarSettings extends CalendarSettingsEvent {
  const SaveCalendarSettings();
}