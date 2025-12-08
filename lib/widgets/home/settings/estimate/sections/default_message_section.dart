import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/estimate/estimate_settings_bloc_export.dart';
import 'package:nsmart_dashboard/widgets/home/settings/shared/modern_section_header.dart';
import 'package:nsmart_dashboard/widgets/home/settings/estimate/components/modern_text_area.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';

/// Estimate Default Message section
class DefaultMessageSection extends StatelessWidget {
  final String message;
  final AppTheme theme;

  const DefaultMessageSection({
    Key? key,
    required this.message,
    required this.theme,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ModernSectionHeader(
          title: 'ESTIMATE DEFAULT MESSAGE',
          theme: theme,
        ),
        const SizedBox(height: 16),
        ModernTextArea(
          label: 'default message',
          value: message,
          onChanged: (value) {
            context
                .read<EstimateSettingsBloc>()
                .add(UpdateDefaultMessage(value));
          },
          theme: theme,
          helperText: 'Custom message that will be placed at the bottom section of the estimate.',
        ),
      ],
    );
  }
}