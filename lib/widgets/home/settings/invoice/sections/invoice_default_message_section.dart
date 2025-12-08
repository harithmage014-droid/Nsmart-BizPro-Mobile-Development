import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/invoice/invoice_settings_bloc_export.dart';
import 'package:nsmart_dashboard/widgets/home/settings/estimate/components/modern_text_area.dart';
import 'package:nsmart_dashboard/widgets/home/settings/shared/modern_section_header.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';

/// Invoice Default Message section
class InvoiceDefaultMessageSection extends StatelessWidget {
  final TextEditingController messageController;
  final AppTheme theme;

  const InvoiceDefaultMessageSection({
    Key? key,
    required this.messageController,
    required this.theme,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ModernSectionHeader(
          title: 'INVOICE DEFAULT MESSAGE',
          theme: theme,
        ),
        const SizedBox(height: 8),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Text(
            'Custom message that will be placed at the bottom section of the invoice.',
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
          label: 'DEFAULT MESSAGE',
          value: messageController.text,
          maxLines: 3,
          onChanged: (value) {
            context
                .read<InvoiceSettingsBloc>()
                .add(UpdateInvoiceDefaultMessage(value));
          },
          theme: theme,
        ),
      ],
    );
  }
}