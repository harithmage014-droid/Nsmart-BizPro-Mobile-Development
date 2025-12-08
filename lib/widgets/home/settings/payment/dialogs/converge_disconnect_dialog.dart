import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/payment/payment_settings_bloc_export.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';

/// Converge Disconnect Confirmation Dialog
class ConvergeDisconnectDialog extends StatelessWidget {
  final AppTheme theme;

  const ConvergeDisconnectDialog({
    Key? key,
    required this.theme,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: theme.isDark
          ? const Color(0xFF1E1E1E)
          : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      title: Text(
        'Disconnect Converge',
        style: TextStyle(
          color: theme.isDark ? Colors.white : Colors.black87,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
      content: Text(
        'Are you sure you want to disconnect Converge? '
        'You will no longer be able to accept payments through this gateway.',
        style: TextStyle(
          color: theme.isDark
              ? Colors.white.withOpacity(0.8)
              : Colors.grey[700],
          height: 1.5,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(
            'Cancel',
            style: TextStyle(
              color: theme.isDark
                  ? Colors.white.withOpacity(0.7)
                  : Colors.grey[700],
            ),
          ),
        ),
        ElevatedButton(
          onPressed: () => _handleDisconnect(context),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red[600],
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: const Text('Disconnect'),
        ),
      ],
    );
  }

  void _handleDisconnect(BuildContext context) {
    context.read<PaymentSettingsBloc>().add(
          const DisconnectConverge(),
        );
    Navigator.pop(context);
  }
}