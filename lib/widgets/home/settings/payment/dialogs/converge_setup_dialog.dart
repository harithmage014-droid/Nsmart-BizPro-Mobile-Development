import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/payment/payment_settings_bloc_export.dart';
import 'package:nsmart_dashboard/widgets/home/settings/app_appearance/components/message_helper.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';

/// Converge Setup Dialog
class ConvergeSetupDialog extends StatefulWidget {
  final AppTheme theme;

  const ConvergeSetupDialog({
    Key? key,
    required this.theme,
  }) : super(key: key);

  @override
  State<ConvergeSetupDialog> createState() => _ConvergeSetupDialogState();
}

class _ConvergeSetupDialogState extends State<ConvergeSetupDialog> {
  final _merchantIdController = TextEditingController();
  final _apiKeyController = TextEditingController();

  @override
  void dispose() {
    _merchantIdController.dispose();
    _apiKeyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: widget.theme.isDark
          ? const Color(0xFF1E1E1E)
          : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      title: Text(
        'Setup Converge',
        style: TextStyle(
          color: widget.theme.isDark ? Colors.white : Colors.black87,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Merchant ID Field
            _buildTextField(
              controller: _merchantIdController,
              label: 'Merchant ID *',
              hint: 'Enter your Converge Merchant ID',
              obscureText: false,
            ),
            const SizedBox(height: 16),

            // API Key Field
            _buildTextField(
              controller: _apiKeyController,
              label: 'API Key *',
              hint: 'Enter your Converge API Key',
              obscureText: true,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(
            'Cancel',
            style: TextStyle(
              color: widget.theme.isDark
                  ? Colors.white.withOpacity(0.7)
                  : Colors.grey[700],
            ),
          ),
        ),
        ElevatedButton(
          onPressed: _handleSetup,
          style: ElevatedButton.styleFrom(
            backgroundColor: widget.theme.mediumPurple,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: const Text('Setup'),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required bool obscureText,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      style: TextStyle(
        color: widget.theme.isDark ? Colors.white : Colors.black87,
      ),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        labelStyle: TextStyle(
          color: widget.theme.isDark
              ? Colors.white.withOpacity(0.7)
              : Colors.grey[700],
        ),
        hintStyle: TextStyle(
          color: widget.theme.isDark
              ? Colors.white.withOpacity(0.3)
              : Colors.grey[400],
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: widget.theme.isDark
                ? Colors.white.withOpacity(0.2)
                : Colors.grey[300]!,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: widget.theme.mediumPurple,
            width: 2,
          ),
        ),
      ),
    );
  }

  void _handleSetup() {
    final merchantId = _merchantIdController.text.trim();
    final apiKey = _apiKeyController.text.trim();

    if (merchantId.isEmpty || apiKey.isEmpty) {
      MessageHelper.showError(
        context,
        'Please fill in all required fields',
      );
      return;
    }

    context.read<PaymentSettingsBloc>().add(
          SetupConverge(
            merchantId: merchantId,
            apiKey: apiKey,
          ),
        );

    Navigator.pop(context);
  }
}