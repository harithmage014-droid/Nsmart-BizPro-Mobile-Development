import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/invoice/invoice_settings_bloc_export.dart';
import 'package:nsmart_dashboard/widgets/home/settings/calendar/components/modern_checkbox_title.dart';
import 'package:nsmart_dashboard/widgets/home/settings/shared/modern_section_header.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';

/// Auto Convert Work Order section
class AutoConvertSection extends StatelessWidget {
  final bool autoConvertWorkOrder;
  final AppTheme theme;

  const AutoConvertSection({
    Key? key,
    required this.autoConvertWorkOrder,
    required this.theme,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ModernSectionHeader(
          title: 'AUTO CONVERT COMPLETED WORK ORDER TO INVOICE',
          theme: theme,
        ),
        const SizedBox(height: 8),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Text(
            'When a Work Order is marked as completed the system will automatically convert the Work Order to Invoice.',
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
          title: 'Auto convert completed work order to invoice',
          value: autoConvertWorkOrder,
          onChanged: (value) {
            context
                .read<InvoiceSettingsBloc>()
                .add(ToggleAutoConvertWorkOrder(value ?? false));
          },
          theme: theme,
        ),
      ],
    );
  }
}