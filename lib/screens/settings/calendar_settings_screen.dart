import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/calendar/calendar_settings_bloc_export.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_bloc.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_state.dart';
import 'package:nsmart_dashboard/widgets/home/settings/app_appearance/components/message_helper.dart';
import 'package:nsmart_dashboard/widgets/home/settings/business_details/components/business_details_action_buttons.dart';
import 'package:nsmart_dashboard/widgets/home/settings/calendar/components/calendar_settings_app_bar.dart';
import 'package:nsmart_dashboard/widgets/home/settings/calendar/components/modern_dropwown_field.dart';
import 'package:nsmart_dashboard/widgets/home/settings/calendar/sections/auto_add_google_section.dart';
import 'package:nsmart_dashboard/widgets/home/settings/calendar/sections/calendar_account_section.dart';
import 'package:nsmart_dashboard/widgets/home/settings/calendar/sections/day_start_end_section.dart';
import 'package:nsmart_dashboard/widgets/home/settings/calendar/sections/event_display_options_section.dart';
import 'package:nsmart_dashboard/widgets/home/settings/shared/modern_section_header.dart';
import '../../models/app_theme.dart';

/// Calendar Settings management screen
class CalendarSettingsScreen extends StatelessWidget {
  const CalendarSettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CalendarSettingsBloc, CalendarSettingsState>(
      listener: _handleStateChanges,
      builder: (context, calendarState) {
        return BlocBuilder<ThemeBloc, ThemeState>(
          builder: (context, themeState) {
            final theme = themeState.currentTheme;
            final data = calendarState.data;

            return Scaffold(
              body: Container(
                decoration: BoxDecoration(
                  gradient: _buildBackgroundGradient(theme),
                ),
                child: SafeArea(
                  child: Column(
                    children: [
                      CalendarSettingsAppBar(theme: theme),
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          child: Column(
                            children: [
                              // Calendar Timezone Section
                              _buildTimezoneSection(context, theme, data),
                              const SizedBox(height: 32),

                              // Job Time Settings Section
                              _buildTimeIntervalSection(context, theme, data),
                              const SizedBox(height: 32),

                              // Calendar Default View Section
                              _buildDefaultViewSection(context, theme, data),
                              const SizedBox(height: 32),

                              // Calendar Week Starts On Section
                              _buildWeekStartSection(context, theme, data),
                              const SizedBox(height: 32),

                              // Calendar Day Starts/Ends On Section
                              DayStartEndSection(data: data, theme: theme),
                              const SizedBox(height: 32),

                              // Calendar Account Section
                              CalendarAccountSection(data: data, theme: theme),
                              const SizedBox(height: 32),

                              // Calendar Event Display Options Section
                              EventDisplayOptionsSection(data: data, theme: theme),
                              const SizedBox(height: 32),

                              // Auto Add to Google Calendar Section
                              AutoAddGoogleSection(data: data, theme: theme),
                              const SizedBox(height: 32),

                              // Calendar Default Tab Section
                              _buildDefaultTabSection(context, theme, data),
                              const SizedBox(height: 32),

                              // Save/Cancel Buttons
                              BusinessDetailsActionButtons(
                                theme: theme,
                                onSave: () => _handleSave(context),
                                onCancel: () => Navigator.pop(context),
                              ),

                              const SizedBox(height: 20),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildTimezoneSection(
      BuildContext context, AppTheme theme, CalendarSettingsData data) {
    return Column(
      children: [
        ModernSectionHeader(
          title: 'CALENDAR TIMEZONE',
          theme: theme,
        ),
        const SizedBox(height: 16),
        ModernDropdownField(
          label: 'TIMEZONE *',
          value: data.timezone,
          items: _getTimezones(),
          onChanged: (value) {
            if (value != null) {
              context.read<CalendarSettingsBloc>().add(
                    UpdateTimezone(value),
                  );
            }
          },
          theme: theme,
          helperText:
              'Select the timezone that will be used to display all calendar dates.',
        ),
      ],
    );
  }

  Widget _buildTimeIntervalSection(
      BuildContext context, AppTheme theme, CalendarSettingsData data) {
    return Column(
      children: [
        ModernSectionHeader(
          title: 'JOB TIME SETTINGS',
          theme: theme,
        ),
        const SizedBox(height: 16),
        ModernDropdownField(
          label: 'TIME INTERVAL',
          value: data.timeInterval,
          items: _getTimeIntervals(),
          onChanged: (value) {
            if (value != null) {
              context.read<CalendarSettingsBloc>().add(
                    UpdateTimeInterval(value),
                  );
            }
          },
          theme: theme,
        ),
      ],
    );
  }

  Widget _buildDefaultViewSection(
      BuildContext context, AppTheme theme, CalendarSettingsData data) {
    return Column(
      children: [
        ModernSectionHeader(
          title: 'CALENDAR DEFAULT VIEW',
          theme: theme,
        ),
        const SizedBox(height: 16),
        ModernDropdownField(
          label: 'DEFAULT VIEW',
          value: data.defaultView,
          items: ['Day', 'Week', 'Month', 'Year'],
          onChanged: (value) {
            if (value != null) {
              context.read<CalendarSettingsBloc>().add(
                    UpdateDefaultView(value),
                  );
            }
          },
          theme: theme,
          helperText: 'Set the calendar default view.',
        ),
      ],
    );
  }

  Widget _buildWeekStartSection(
      BuildContext context, AppTheme theme, CalendarSettingsData data) {
    return Column(
      children: [
        ModernSectionHeader(
          title: 'CALENDAR WEEK STARTS ON',
          theme: theme,
        ),
        const SizedBox(height: 16),
        ModernDropdownField(
          label: '',
          value: data.weekStartDay,
          items: [
            'Sunday',
            'Monday',
            'Tuesday',
            'Wednesday',
            'Thursday',
            'Friday',
            'Saturday'
          ],
          onChanged: (value) {
            if (value != null) {
              context.read<CalendarSettingsBloc>().add(
                    UpdateWeekStartDay(value),
                  );
            }
          },
          theme: theme,
          helperText: 'Select the day when a week starts.',
        ),
      ],
    );
  }

  Widget _buildDefaultTabSection(
      BuildContext context, AppTheme theme, CalendarSettingsData data) {
    return Column(
      children: [
        ModernSectionHeader(
          title: 'CALENDAR DEFAULT TAB',
          theme: theme,
        ),
        const SizedBox(height: 16),
        ModernDropdownField(
          label: 'DEFAULT TAB',
          value: data.defaultTab,
          items: ['Day', 'Week', 'Month', 'Year'],
          onChanged: (value) {
            if (value != null) {
              context.read<CalendarSettingsBloc>().add(
                    UpdateDefaultTab(value),
                  );
            }
          },
          theme: theme,
          helperText: 'Set the calendar default view.',
        ),
      ],
    );
  }

  void _handleStateChanges(
      BuildContext context, CalendarSettingsState state) {
    if (state is CalendarSettingsSaved) {
      MessageHelper.showSuccess(
        context,
        'Calendar settings saved successfully!',
      );
    } else if (state is CalendarSettingsError) {
      MessageHelper.showError(context, state.message);
    }
  }

  LinearGradient _buildBackgroundGradient(AppTheme theme) {
    return theme.isDark
        ? LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [theme.darkPurple, theme.deepPurple, Colors.black],
          )
        : const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFF5F7FA), Color(0xFFE8EEF5), Color(0xFFD6E4F0)],
          );
  }

  void _handleSave(BuildContext context) {
    context.read<CalendarSettingsBloc>().add(const SaveCalendarSettings());
  }

  List<String> _getTimezones() {
    return [
      'America/Chicago',
      'America/New_York',
      'America/Los_Angeles',
      'America/Denver',
      'America/Phoenix',
      'America/Anchorage',
      'Pacific/Honolulu',
    ];
  }

  List<String> _getTimeIntervals() {
    return [
      '15 minutes',
      '30 minutes',
      '1 hour',
      '2 hours',
      '3 hours',
      '4 hours',
    ];
  }
}