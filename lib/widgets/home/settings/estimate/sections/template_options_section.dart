import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/estimate/estimate_settings_bloc_export.dart';
import 'package:nsmart_dashboard/widgets/home/settings/shared/modern_section_header.dart';
import 'package:nsmart_dashboard/widgets/home/settings/calendar/components/modern_checkbox_title.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';

/// Estimate Template hide options section (6 checkboxes)
class TemplateOptionsSection extends StatelessWidget {
  final EstimateSettingsData data;
  final AppTheme theme;

  const TemplateOptionsSection({
    Key? key,
    required this.data,
    required this.theme,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ModernSectionHeader(
          title: 'ESTIMATE TEMPLATE',
          theme: theme,
        ),
        const SizedBox(height: 8),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Text(
            'Select from the options below the item fields you want hidden on your Estimate template.',
            style: TextStyle(
              color: theme.isDark
                  ? Colors.white.withOpacity(0.6)
                  : theme.secondaryText,
              fontSize: 14,
            ),
          ),
        ),
        const SizedBox(height: 12),
        _buildCheckbox(context, 'Hide item price', data.hideItemPrice, 'itemPrice'),
        _buildCheckbox(context, 'Hide item quantity', data.hideItemQuantity, 'itemQuantity'),
        _buildCheckbox(context, 'Hide item tax', data.hideItemTax, 'itemTax'),
        _buildCheckbox(context, 'Hide item discount', data.hideItemDiscount, 'itemDiscount'),
        _buildCheckbox(context, 'Hide item total', data.hideItemTotal, 'itemTotal'),
        _buildCheckbox(context, 'Hide total amount', data.hideTotalAmount, 'totalAmount'),
      ],
    );
  }

  Widget _buildCheckbox(BuildContext context, String title, bool value, String option) {
    return ModernCheckboxTile(
      title: title,
      value: value,
      onChanged: (newValue) {
        context.read<EstimateSettingsBloc>().add(
              ToggleTemplateHideOption(
                option: option,
                value: newValue ?? false,
              ),
            );
      },
      theme: theme,
    );
  }
}