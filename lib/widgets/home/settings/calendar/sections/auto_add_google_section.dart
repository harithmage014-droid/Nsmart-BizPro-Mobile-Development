import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/calendar/calendar_settings_bloc_export.dart';
import 'package:nsmart_dashboard/widgets/home/settings/calendar/components/modern_checkbox_title.dart';
import 'package:nsmart_dashboard/widgets/home/settings/shared/modern_section_header.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';

/// Auto Add to Google Calendar section
class AutoAddGoogleSection extends StatelessWidget {
  final CalendarSettingsData data;
  final AppTheme theme;

  const AutoAddGoogleSection({
    Key? key,
    required this.data,
    required this.theme,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ModernSectionHeader(
          title: 'AUTO ADD TO GOOGLE CALENDAR',
          theme: theme,
        ),
        const SizedBox(height: 16),
        ModernCheckboxTile(
          title: 'Appointments',
          value: data.autoAddAppointments,
          onChanged: (value) {
            context.read<CalendarSettingsBloc>().add(
                  ToggleAutoAddOption(
                    module: 'appointments',
                    value: value ?? false,
                  ),
                );
          },
          theme: theme,
        ),
        ModernCheckboxTile(
          title: 'Jobs',
          value: data.autoAddJobs,
          onChanged: (value) {
            context.read<CalendarSettingsBloc>().add(
                  ToggleAutoAddOption(
                    module: 'jobs',
                    value: value ?? false,
                  ),
                );
          },
          theme: theme,
        ),
        ModernCheckboxTile(
          title: 'Events',
          value: data.autoAddEvents,
          onChanged: (value) {
            context.read<CalendarSettingsBloc>().add(
                  ToggleAutoAddOption(
                    module: 'events',
                    value: value ?? false,
                  ),
                );
          },
          theme: theme,
        ),
        ModernCheckboxTile(
          title: 'Service Tickets',
          value: data.autoAddServiceTickets,
          onChanged: (value) {
            context.read<CalendarSettingsBloc>().add(
                  ToggleAutoAddOption(
                    module: 'serviceTickets',
                    value: value ?? false,
                  ),
                );
          },
          theme: theme,
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Text(
            'Select which module will auto add to your google calendar.',
            style: TextStyle(
              color: theme.isDark
                  ? Colors.white.withOpacity(0.4)
                  : Colors.grey.shade600,
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }
}