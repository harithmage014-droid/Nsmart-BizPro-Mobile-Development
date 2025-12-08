import 'package:flutter/material.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';

/// Widget displayed when there are no linked accounts
class EmptyAccountsState extends StatelessWidget {
  final AppTheme theme;

  const EmptyAccountsState({
    Key? key,
    required this.theme,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.link_off,
            size: 80,
            color: theme.isDark
                ? Colors.white.withOpacity(0.3)
                : Colors.grey.shade400,
          ),
          const SizedBox(height: 24),
          Text(
            'No Linked Accounts',
            style: TextStyle(
              color: theme.isDark
                  ? Colors.white.withOpacity(0.6)
                  : theme.secondaryText,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Tap the + button to add an account',
            style: TextStyle(
              color: theme.isDark
                  ? Colors.white.withOpacity(0.4)
                  : Colors.grey.shade600,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}