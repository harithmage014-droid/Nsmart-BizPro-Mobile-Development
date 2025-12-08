import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/calendar/calendar_settings_bloc_export.dart';
import 'package:nsmart_dashboard/widgets/home/settings/calendar/components/modern_checkbox_title.dart';
import 'package:nsmart_dashboard/widgets/home/settings/shared/modern_section_header.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';

/// Calendar Event Display Options section
class EventDisplayOptionsSection extends StatelessWidget {
  final CalendarSettingsData data;
  final AppTheme theme;

  const EventDisplayOptionsSection({
    Key? key,
    required this.data,
    required this.theme,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ModernSectionHeader(
          title: 'CALENDAR EVENT DISPLAY OPTIONS',
          theme: theme,
        ),
        const SizedBox(height: 16),
        ModernCheckboxTile(
          title: 'Customer name',
          value: data.showCustomerName,
          onChanged: (value) {
            context.read<CalendarSettingsBloc>().add(
                  ToggleEventDisplayOption(
                    option: 'customerName',
                    value: value ?? false,
                  ),
                );
          },
          theme: theme,
        ),
        ModernCheckboxTile(
          title: 'Job address and description',
          value: data.showJobAddress,
          onChanged: (value) {
            context.read<CalendarSettingsBloc>().add(
                  ToggleEventDisplayOption(
                    option: 'jobAddress',
                    value: value ?? false,
                  ),
                );
          },
          theme: theme,
        ),
        ModernCheckboxTile(
          title: 'Price',
          value: data.showPrice,
          onChanged: (value) {
            context.read<CalendarSettingsBloc>().add(
                  ToggleEventDisplayOption(
                    option: 'price',
                    value: value ?? false,
                  ),
                );
          },
          theme: theme,
        ),
        ModernCheckboxTile(
          title: 'URL links',
          value: data.showUrlLinks,
          onChanged: (value) {
            context.read<CalendarSettingsBloc>().add(
                  ToggleEventDisplayOption(
                    option: 'urlLinks',
                    value: value ?? false,
                  ),
                );
          },
          theme: theme,
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Text(
            'Set the calendar information.',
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