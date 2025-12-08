import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/calendar/calendar_settings_bloc_export.dart';
import 'package:nsmart_dashboard/widgets/home/settings/calendar/components/modern_time_picker_field.dart';
import 'package:nsmart_dashboard/widgets/home/settings/shared/modern_section_header.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';

/// Calendar Day Starts/Ends section
class DayStartEndSection extends StatelessWidget {
  final CalendarSettingsData data;
  final AppTheme theme;

  const DayStartEndSection({
    Key? key,
    required this.data,
    required this.theme,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ModernSectionHeader(
          title: 'CALENDAR DAY STARTS/ENDS ON',
          theme: theme,
        ),
        const SizedBox(height: 16),
        ModernTimePickerField(
          label: 'CALENDAR DAY STARTS ON',
          time: data.dayStartTime,
          onTimeChanged: (time) {
            context.read<CalendarSettingsBloc>().add(
                  UpdateDayStartTime(time),
                );
          },
          theme: theme,
        ),
        const SizedBox(height: 12),
        ModernTimePickerField(
          label: 'CALENDAR DAY ENDS ON',
          time: data.dayEndTime,
          onTimeChanged: (time) {
            context.read<CalendarSettingsBloc>().add(
                  UpdateDayEndTime(time),
                );
          },
          theme: theme,
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Text(
            'Select the start and end time of the day.',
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