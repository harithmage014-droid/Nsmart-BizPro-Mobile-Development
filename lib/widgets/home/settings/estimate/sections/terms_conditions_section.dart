import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/estimate/estimate_settings_bloc_export.dart';
import 'package:nsmart_dashboard/widgets/home/settings/shared/modern_section_header.dart';
import 'package:nsmart_dashboard/widgets/home/settings/estimate/components/modern_text_area.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';

/// Estimate Terms & Conditions section
class TermsConditionsSection extends StatelessWidget {
  final String terms;
  final AppTheme theme;

  const TermsConditionsSection({
    Key? key,
    required this.terms,
    required this.theme,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ModernSectionHeader(
          title: 'ESTIMATE TERMS & CONDITIONS',
          theme: theme,
        ),
        const SizedBox(height: 16),
        ModernTextArea(
          label: 'terms & conditions',
          value: terms,
          onChanged: (value) {
            context
                .read<EstimateSettingsBloc>()
                .add(UpdateTermsConditions(value));
          },
          theme: theme,
          maxLines: 8,
          helperText: 'Your T&C that will appear at the bottom section of the estimate.',
        ),
      ],
    );
  }
}