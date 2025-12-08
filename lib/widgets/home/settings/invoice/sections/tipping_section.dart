import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/invoice/invoice_settings_bloc_export.dart';
import 'package:nsmart_dashboard/widgets/home/settings/calendar/components/modern_checkbox_title.dart';
import 'package:nsmart_dashboard/widgets/home/settings/shared/modern_section_header.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';

/// Tipping section
class TippingSection extends StatelessWidget {
  final bool acceptTip;
  final AppTheme theme;

  const TippingSection({
    Key? key,
    required this.acceptTip,
    required this.theme,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ModernSectionHeader(
          title: 'TIPPING',
          theme: theme,
        ),
        const SizedBox(height: 8),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Text(
            'Allows you to accept tip along with the credit card payments when the customer pays an invoice online.',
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
          title: 'Accept tip',
          value: acceptTip,
          onChanged: (value) {
            context
                .read<InvoiceSettingsBloc>()
                .add(ToggleAcceptTip(value ?? false));
          },
          theme: theme,
        ),
      ],
    );
  }
}