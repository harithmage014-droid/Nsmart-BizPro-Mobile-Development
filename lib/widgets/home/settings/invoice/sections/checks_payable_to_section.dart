import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/invoice/invoice_settings_bloc_export.dart';
import 'package:nsmart_dashboard/widgets/home/settings/business_details/components/modern_text_field.dart';
import 'package:nsmart_dashboard/widgets/home/settings/shared/modern_section_header.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';

/// Checks Payable To section
class ChecksPayableToSection extends StatefulWidget {
  final TextEditingController checksPayableController;
  final AppTheme theme;

  const ChecksPayableToSection({
    Key? key,
    required this.checksPayableController,
    required this.theme,
  }) : super(key: key);

  @override
  State<ChecksPayableToSection> createState() => _ChecksPayableToSectionState();
}

class _ChecksPayableToSectionState extends State<ChecksPayableToSection> {
  @override
  void initState() {
    super.initState();
    widget.checksPayableController.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    widget.checksPayableController.removeListener(_onTextChanged);
    super.dispose();
  }

  void _onTextChanged() {
    context
        .read<InvoiceSettingsBloc>()
        .add(UpdateChecksPayableTo(widget.checksPayableController.text));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ModernSectionHeader(
          title: 'MAKE CHECKS PAYABLE TO',
          theme: widget.theme,
        ),
        const SizedBox(height: 8),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Text(
            'This field will appear in the invoice payment section.',
            style: TextStyle(
              color: widget.theme.isDark
                  ? Colors.white.withOpacity(0.6)
                  : widget.theme.secondaryText,
              fontSize: 14,
            ),
          ),
        ),
        const SizedBox(height: 12),
        ModernTextField(
          label: 'NAME TO APPEAR *',
          controller: widget.checksPayableController,
          theme: widget.theme,
        ),
      ],
    );
  }
}