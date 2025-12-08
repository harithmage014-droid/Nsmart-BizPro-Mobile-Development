import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/estimate/estimate_settings_bloc_export.dart';
import 'package:nsmart_dashboard/widgets/home/settings/shared/modern_section_header.dart';
import 'package:nsmart_dashboard/widgets/home/settings/calendar/components/modern_dropwown_field.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';

/// Estimate Default Expire Period section
class ExpirePeriodSection extends StatelessWidget {
  final String currentPeriod;
  final AppTheme theme;

  const ExpirePeriodSection({
    Key? key,
    required this.currentPeriod,
    required this.theme,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ModernSectionHeader(
          title: 'ESTIMATE DEFAULT EXPIRE PERIOD',
          theme: theme,
        ),
        const SizedBox(height: 8),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Text(
            'Number of weeks, when submitted Estimate will expire, if the customer takes no action in response.',
            style: TextStyle(
              color: theme.isDark
                  ? Colors.white.withOpacity(0.6)
                  : theme.secondaryText,
              fontSize: 14,
            ),
          ),
        ),
        const SizedBox(height: 12),
        ModernDropdownField(
          label: '',
          value: currentPeriod,
          items: _getExpirePeriods(),
          onChanged: (value) {
            if (value != null) {
              context
                  .read<EstimateSettingsBloc>()
                  .add(UpdateExpirePeriod(value));
            }
          },
          theme: theme,
        ),
      ],
    );
  }

  List<String> _getExpirePeriods() {
    return [
      '1 week',
      '2 weeks',
      '3 weeks',
      '4 weeks',
      '5 weeks',
      '6 weeks',
      '8 weeks',
    ];
  }
}