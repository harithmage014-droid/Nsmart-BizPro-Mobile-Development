import 'package:equatable/equatable.dart';

/// Model class for calendar settings data
class CalendarSettingsData {
  // Calendar Timezone
  final String timezone;

  // Job Time Settings
  final String timeInterval;

  // Calendar Default View
  final String defaultView;

  // Calendar Week Starts On
  final String weekStartDay;

  // Calendar Day Start/End Times
  final String dayStartTime;
  final String dayEndTime;

  // Calendar Account
  final String calendarAccount;

  // Calendar Default Tab
  final String defaultTab;

  // Calendar Event Display Options
  final bool showCustomerName;
  final bool showJobAddress;
  final bool showPrice;
  final bool showUrlLinks;

  // Auto Add to Google Calendar
  final bool autoAddAppointments;
  final bool autoAddJobs;
  final bool autoAddEvents;
  final bool autoAddServiceTickets;

  const CalendarSettingsData({
    this.timezone = 'America/Chicago',
    this.timeInterval = '2 hours',
    this.defaultView = 'Week',
    this.weekStartDay = 'Sunday',
    this.dayStartTime = '08:00 AM',
    this.dayEndTime = '05:00 PM',
    this.calendarAccount = 'GMail/GSuite - Connected',
    this.defaultTab = 'Month',
    this.showCustomerName = true,
    this.showJobAddress = true,
    this.showPrice = true,
    this.showUrlLinks = true,
    this.autoAddAppointments = true,
    this.autoAddJobs = true,
    this.autoAddEvents = true,
    this.autoAddServiceTickets = true,
  });

  CalendarSettingsData copyWith({
    String? timezone,
    String? timeInterval,
    String? defaultView,
    String? weekStartDay,
    String? dayStartTime,
    String? dayEndTime,
    String? calendarAccount,
    String? defaultTab,
    bool? showCustomerName,
    bool? showJobAddress,
    bool? showPrice,
    bool? showUrlLinks,
    bool? autoAddAppointments,
    bool? autoAddJobs,
    bool? autoAddEvents,
    bool? autoAddServiceTickets,
  }) {
    return CalendarSettingsData(
      timezone: timezone ?? this.timezone,
      timeInterval: timeInterval ?? this.timeInterval,
      defaultView: defaultView ?? this.defaultView,
      weekStartDay: weekStartDay ?? this.weekStartDay,
      dayStartTime: dayStartTime ?? this.dayStartTime,
      dayEndTime: dayEndTime ?? this.dayEndTime,
      calendarAccount: calendarAccount ?? this.calendarAccount,
      defaultTab: defaultTab ?? this.defaultTab,
      showCustomerName: showCustomerName ?? this.showCustomerName,
      showJobAddress: showJobAddress ?? this.showJobAddress,
      showPrice: showPrice ?? this.showPrice,
      showUrlLinks: showUrlLinks ?? this.showUrlLinks,
      autoAddAppointments: autoAddAppointments ?? this.autoAddAppointments,
      autoAddJobs: autoAddJobs ?? this.autoAddJobs,
      autoAddEvents: autoAddEvents ?? this.autoAddEvents,
      autoAddServiceTickets:
          autoAddServiceTickets ?? this.autoAddServiceTickets,
    );
  }
}

/// Base class for all calendar settings states
abstract class CalendarSettingsState extends Equatable {
  final CalendarSettingsData data;

  const CalendarSettingsState(this.data);

  @override
  List<Object?> get props => [
        data.timezone,
        data.timeInterval,
        data.defaultView,
        data.weekStartDay,
        data.dayStartTime,
        data.dayEndTime,
        data.calendarAccount,
        data.defaultTab,
        data.showCustomerName,
        data.showJobAddress,
        data.showPrice,
        data.showUrlLinks,
        data.autoAddAppointments,
        data.autoAddJobs,
        data.autoAddEvents,
        data.autoAddServiceTickets,
      ];
}

/// Initial state
class CalendarSettingsInitial extends CalendarSettingsState {
  const CalendarSettingsInitial() : super(const CalendarSettingsData());
}

/// State when settings are being loaded
class CalendarSettingsLoading extends CalendarSettingsState {
  const CalendarSettingsLoading(CalendarSettingsData data) : super(data);
}

/// State when settings have been successfully loaded/updated
class CalendarSettingsLoaded extends CalendarSettingsState {
  const CalendarSettingsLoaded(CalendarSettingsData data) : super(data);
}

/// State when saving
class CalendarSettingsSaving extends CalendarSettingsState {
  const CalendarSettingsSaving(CalendarSettingsData data) : super(data);
}

/// State when save is successful
class CalendarSettingsSaved extends CalendarSettingsState {
  const CalendarSettingsSaved(CalendarSettingsData data) : super(data);
}

/// State when an error occurs
class CalendarSettingsError extends CalendarSettingsState {
  final String message;

  const CalendarSettingsError(CalendarSettingsData data, this.message)
      : super(data);

  @override
  List<Object?> get props => [...super.props, message];
}