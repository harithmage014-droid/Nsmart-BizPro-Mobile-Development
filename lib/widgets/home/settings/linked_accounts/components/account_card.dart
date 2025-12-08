import 'package:flutter/material.dart';
import 'package:nsmart_dashboard/blocs/settings/linked_accounts/linked_accounts_state.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';

/// Card displaying a single linked account
class AccountCard extends StatelessWidget {
  final LinkedAccount account;
  final AppTheme theme;
  final VoidCallback onRemove;

  const AccountCard({
    Key? key,
    required this.account,
    required this.theme,
    required this.onRemove,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.isDark
            ? Colors.white.withOpacity(0.05)
            : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: theme.isDark
              ? Colors.white.withOpacity(0.1)
              : Colors.grey.shade300,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(theme.isDark ? 0.2 : 0.05),
            blurRadius: theme.isDark ? 8 : 4,
            offset: Offset(0, theme.isDark ? 4 : 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  account.businessName,
                  style: TextStyle(
                    color: theme.isDark ? Colors.white : theme.primaryText,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  account.email,
                  style: TextStyle(
                    color: theme.isDark
                        ? Colors.white.withOpacity(0.7)
                        : theme.secondaryText,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          if (account.isVerified)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'Verified',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          const SizedBox(width: 8),
          IconButton(
            onPressed: onRemove,
            icon: const Icon(Icons.delete_outline),
            color: Colors.red,
            iconSize: 24,
          ),
        ],
      ),
    );
  }
}