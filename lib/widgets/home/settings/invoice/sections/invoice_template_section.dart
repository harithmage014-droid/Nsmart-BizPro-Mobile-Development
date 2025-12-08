import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/invoice/invoice_settings_bloc_export.dart';
import 'package:nsmart_dashboard/widgets/home/settings/calendar/components/modern_checkbox_title.dart';
import 'package:nsmart_dashboard/widgets/home/settings/shared/modern_section_header.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';

/// Invoice Template Options section
class InvoiceTemplateSection extends StatelessWidget {
  final InvoiceSettingsData data;
  final AppTheme theme;

  const InvoiceTemplateSection({
    Key? key,
    required this.data,
    required this.theme,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ModernSectionHeader(
          title: 'INVOICE TEMPLATE',
          theme: theme,
        ),
        const SizedBox(height: 8),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Text(
            'Select from the options below the item fields you want hidden on your invoice template.',
            style: TextStyle(
              color: theme.isDark
                  ? Colors.white.withOpacity(0.6)
                  : theme.secondaryText,
              fontSize: 14,
            ),
          ),
        ),
        const SizedBox(height: 12),
        _buildCheckbox(
          context,
          title: 'Hide item price',
          value: data.hideItemPrice,
          onChanged: (value) => context
              .read<InvoiceSettingsBloc>()
              .add(ToggleHideItemPrice(value ?? false)),
        ),
        _buildCheckbox(
          context,
          title: 'Hide item quantity',
          value: data.hideItemQuantity,
          onChanged: (value) => context
              .read<InvoiceSettingsBloc>()
              .add(ToggleHideItemQuantity(value ?? false)),
        ),
        _buildCheckbox(
          context,
          title: 'Hide item tax',
          value: data.hideItemTax,
          onChanged: (value) => context
              .read<InvoiceSettingsBloc>()
              .add(ToggleHideItemTax(value ?? false)),
        ),
        _buildCheckbox(
          context,
          title: 'Hide item discount',
          value: data.hideItemDiscount,
          onChanged: (value) => context
              .read<InvoiceSettingsBloc>()
              .add(ToggleHideItemDiscount(value ?? false)),
        ),
        _buildCheckbox(
          context,
          title: 'Hide item total',
          value: data.hideItemTotal,
          onChanged: (value) => context
              .read<InvoiceSettingsBloc>()
              .add(ToggleHideItemTotal(value ?? false)),
        ),
        _buildCheckbox(
          context,
          title: 'Hide mmr in service invoice',
          value: data.hideMmrInServiceInvoice,
          onChanged: (value) => context
              .read<InvoiceSettingsBloc>()
              .add(ToggleHideMmrInServiceInvoice(value ?? false)),
        ),
        _buildCheckbox(
          context,
          title: 'Hide otp in service invoice',
          value: data.hideOtpInServiceInvoice,
          onChanged: (value) => context
              .read<InvoiceSettingsBloc>()
              .add(ToggleHideOtpInServiceInvoice(value ?? false)),
        ),
      ],
    );
  }

  Widget _buildCheckbox(
    BuildContext context, {
    required String title,
    required bool value,
    required Function(bool?) onChanged,
  }) {
    return ModernCheckboxTile(
      title: title,
      value: value,
      onChanged: onChanged,
      theme: theme,
    );
  }
}