import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/invoice/invoice_settings_bloc_export.dart';
import 'package:nsmart_dashboard/widgets/home/settings/estimate/components/modern_text_area.dart';
import 'package:nsmart_dashboard/widgets/home/settings/shared/modern_section_header.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';

/// Invoice Terms & Conditions section
class InvoiceTermsConditionsSection extends StatelessWidget {
  final TextEditingController termsController;
  final AppTheme theme;

  const InvoiceTermsConditionsSection({
    Key? key,
    required this.termsController,
    required this.theme,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ModernSectionHeader(
          title: 'INVOICE DEFAULT TERMS & CONDITIONS',
          theme: theme,
        ),
        const SizedBox(height: 8),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Text(
            'Your T&C that will appear at the bottom section of the invoice.',
            style: TextStyle(
              color: theme.isDark
                  ? Colors.white.withOpacity(0.6)
                  : theme.secondaryText,
              fontSize: 14,
            ),
          ),
        ),
        const SizedBox(height: 12),
        ModernTextArea(
          label: 'TERMS & CONDITIONS',
          value: termsController.text,
          maxLines: 8,
          onChanged: (value) {
            context
                .read<InvoiceSettingsBloc>()
                .add(UpdateInvoiceTermsConditions(value));
          },
          theme: theme,
        ),
      ],
    );
  }
}