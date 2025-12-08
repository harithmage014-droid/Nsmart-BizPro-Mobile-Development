import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/estimate/estimate_settings_bloc_export.dart';
import 'package:nsmart_dashboard/widgets/home/settings/shared/modern_section_header.dart';
import 'package:nsmart_dashboard/widgets/home/settings/calendar/components/modern_checkbox_title.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';

/// Capture E-Signature section
class CaptureSignatureSection extends StatelessWidget {
  final bool captureSignature;
  final AppTheme theme;

  const CaptureSignatureSection({
    Key? key,
    required this.captureSignature,
    required this.theme,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ModernSectionHeader(
          title: 'CAPTURE E-SIGNATURE WHILE ACCEPTING THE ESTIMATE',
          theme: theme,
        ),
        const SizedBox(height: 8),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Text(
            'On accept Estimate the customer will have to sign the Estimate.',
            style: TextStyle(
              color: theme.isDark
                  ? Colors.white.withOpacity(0.6)
                  : theme.secondaryText,
              fontSize: 14,
            ),
          ),
        ),
        const SizedBox(height: 12),
        ModernCheckboxTile(
          title: 'Capture customer e-signature',
          value: captureSignature,
          onChanged: (value) {
            context.read<EstimateSettingsBloc>().add(
                  ToggleCaptureSignature(value ?? false),
                );
          },
          theme: theme,
        ),
      ],
    );
  }
}