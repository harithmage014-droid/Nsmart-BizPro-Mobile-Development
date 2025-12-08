import 'package:flutter/material.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';

/// Calendar account connection button
class CalendarAccountButton extends StatelessWidget {
  final String accountName;
  final bool isConnected;
  final VoidCallback onTap;
  final AppTheme theme;

  const CalendarAccountButton({
    Key? key,
    required this.accountName,
    required this.isConnected,
    required this.onTap,
    required this.theme,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: theme.isDark
                  ? Colors.white.withOpacity(0.05)
                  : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isConnected
                    ? theme.mediumPurple
                    : (theme.isDark
                        ? Colors.white.withOpacity(0.1)
                        : Colors.grey.shade300),
                width: isConnected ? 2 : 1,
              ),
            ),
            child: Center(
              child: Text(
                accountName,
                style: TextStyle(
                  color: theme.isDark ? Colors.white : theme.primaryText,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}