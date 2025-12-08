import 'package:flutter/material.dart';
import 'package:nsmart_dashboard/blocs/settings/payment/payment_settings_bloc_export.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';

/// Converge payment gateway card section
class ConvergeCardSection extends StatelessWidget {
  final PaymentSettingsData data;
  final AppTheme theme;
  final VoidCallback onSetupTap;
  final VoidCallback onDisconnectTap;

  const ConvergeCardSection({
    Key? key,
    required this.data,
    required this.theme,
    required this.onSetupTap,
    required this.onDisconnectTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: theme.isDark
            ? Colors.white.withOpacity(0.05)
            : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: theme.isDark
              ? Colors.white.withOpacity(0.1)
              : Colors.grey.withOpacity(0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: theme.isDark
                ? Colors.black.withOpacity(0.3)
                : Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with title and status
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Converge',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: theme.isDark ? Colors.white : Colors.black87,
                ),
              ),
              if (data.isConvergeConnected) _buildConnectedBadge(),
            ],
          ),
          const SizedBox(height: 12),

          // Description
          Text(
            'Accept payments in any way your business requires with Converge payment gateway.',
            style: TextStyle(
              fontSize: 15,
              color: theme.isDark
                  ? Colors.white.withOpacity(0.7)
                  : Colors.grey[600],
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),

          // Merchant ID display (if connected)
          if (data.isConvergeConnected && data.merchantId.isNotEmpty) ...[
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: theme.isDark
                    ? Colors.white.withOpacity(0.05)
                    : Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.badge_outlined,
                    size: 20,
                    color: theme.isDark
                        ? Colors.white.withOpacity(0.7)
                        : Colors.grey[700],
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Merchant ID',
                          style: TextStyle(
                            fontSize: 12,
                            color: theme.isDark
                                ? Colors.white.withOpacity(0.5)
                                : Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          data.merchantId,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: theme.isDark ? Colors.white : Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],

          // Action button
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton.icon(
              onPressed: data.isConvergeConnected ? onDisconnectTap : onSetupTap,
              icon: Icon(
                data.isConvergeConnected ? Icons.link_off : Icons.settings,
                size: 20,
              ),
              label: Text(
                data.isConvergeConnected ? 'Disconnect' : 'Setup',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: data.isConvergeConnected
                    ? Colors.red[600]
                    : theme.mediumPurple,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConnectedBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: Colors.green.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.green,
          width: 1.5,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Icon(
            Icons.check_circle,
            size: 16,
            color: Colors.green,
          ),
          SizedBox(width: 6),
          Text(
            'Connected',
            style: TextStyle(
              color: Colors.green,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}