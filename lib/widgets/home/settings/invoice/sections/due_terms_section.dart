import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/invoice/invoice_settings_bloc_export.dart';
import 'package:nsmart_dashboard/widgets/home/settings/calendar/components/modern_dropwown_field.dart';
import 'package:nsmart_dashboard/widgets/home/settings/shared/modern_section_header.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';

/// Due Terms section
class DueTermsSection extends StatelessWidget {
  final String dueTerms;
  final AppTheme theme;

  const DueTermsSection({
    Key? key,
    required this.dueTerms,
    required this.theme,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ModernSectionHeader(
          title: 'DUE TERMS',
          theme: theme,
        ),
        const SizedBox(height: 8),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Text(
            'System calculates due date based on this option.',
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
          label: 'DUE TERMS',
          value: dueTerms,
          items: const [
            'Due on receipt',
            'Net 7',
            'Net 15',
            'Net 30',
            'Net 45',
            'Net 60',
            'Net 90',
          ],
          onChanged: (value) {
            if (value != null) {
              context.read<InvoiceSettingsBloc>().add(UpdateDueTerms(value));
            }
          },
          theme: theme,
        ),
      ],
    );
  }
}