import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/invoice/invoice_settings_bloc_export.dart';
import 'package:nsmart_dashboard/widgets/home/settings/estimate/components/compact_text_field.dart';
import 'package:nsmart_dashboard/widgets/home/settings/shared/modern_section_header.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';

/// Invoice Number section
class InvoiceNumberSection extends StatelessWidget {
  final TextEditingController prefixController;
  final TextEditingController nextNumberController;
  final AppTheme theme;

  const InvoiceNumberSection({
    Key? key,
    required this.prefixController,
    required this.nextNumberController,
    required this.theme,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ModernSectionHeader(
          title: 'INVOICE NUMBER',
          theme: theme,
        ),
        const SizedBox(height: 8),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Text(
            'Set the prefix and the next auto-generated number.',
            style: TextStyle(
              color: theme.isDark
                  ? Colors.white.withOpacity(0.6)
                  : theme.secondaryText,
              fontSize: 14,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              Expanded(
                child: CompactTextField(
                  label: 'PREFIX *',
                  controller: prefixController,
                  onChanged: (value) {
                    context
                        .read<InvoiceSettingsBloc>()
                        .add(UpdateInvoicePrefix(value));
                  },
                  theme: theme,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: CompactTextField(
                  label: 'NEXT NUMBER *',
                  controller: nextNumberController,
                  keyboardType: TextInputType.number,
                  onChanged: (value) {
                    context
                        .read<InvoiceSettingsBloc>()
                        .add(UpdateNextInvoiceNumber(value));
                  },
                  theme: theme,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}