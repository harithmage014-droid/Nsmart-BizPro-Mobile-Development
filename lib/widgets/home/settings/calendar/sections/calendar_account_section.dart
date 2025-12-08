import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/calendar/calendar_settings_bloc_export.dart';
import 'package:nsmart_dashboard/widgets/home/settings/calendar/components/calendar_account_button.dart';
import 'package:nsmart_dashboard/widgets/home/settings/shared/modern_section_header.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';

/// Calendar Account section
class CalendarAccountSection extends StatelessWidget {
  final CalendarSettingsData data;
  final AppTheme theme;

  const CalendarAccountSection({
    Key? key,
    required this.data,
    required this.theme,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ModernSectionHeader(
          title: 'CALENDAR ACCOUNT',
          theme: theme,
        ),
        const SizedBox(height: 16),
        CalendarAccountButton(
          accountName: 'GMail/GSuite - Connected',
          isConnected: data.calendarAccount == 'GMail/GSuite - Connected',
          onTap: () {
            context.read<CalendarSettingsBloc>().add(
                  const UpdateCalendarAccount('GMail/GSuite - Connected'),
                );
          },
          theme: theme,
        ),
        CalendarAccountButton(
          accountName: 'Outlook',
          isConnected: data.calendarAccount == 'Outlook',
          onTap: () {
            context.read<CalendarSettingsBloc>().add(
                  const UpdateCalendarAccount('Outlook'),
                );
          },
          theme: theme,
        ),
        CalendarAccountButton(
          accountName: 'iCloud',
          isConnected: data.calendarAccount == 'iCloud',
          onTap: () {
            context.read<CalendarSettingsBloc>().add(
                  const UpdateCalendarAccount('iCloud'),
                );
          },
          theme: theme,
        ),
      ],
    );
  }
}