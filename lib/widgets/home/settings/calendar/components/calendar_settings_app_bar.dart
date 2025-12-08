import 'package:flutter/material.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';

/// Reusable app bar for calendar settings screen
class CalendarSettingsAppBar extends StatelessWidget {
  final AppTheme theme;

  const CalendarSettingsAppBar({
    Key? key,
    required this.theme,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: theme.isDark ? null : Colors.white,
        border: theme.isDark
            ? null
            : Border(
                bottom: BorderSide(
                  color: Colors.grey.withOpacity(0.2),
                  width: 1,
                ),
              ),
      ),
      child: Row(
        children: [
          _buildBackButton(context),
          Expanded(
            child: Center(
              child: Text(
                'Calendar Settings',
                style: TextStyle(
                  color: theme.isDark ? Colors.white : theme.primaryText,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  shadows: theme.isDark
                      ? [
                          const Shadow(
                            color: Colors.black26,
                            offset: Offset(0, 2),
                            blurRadius: 8,
                          )
                        ]
                      : null,
                ),
              ),
            ),
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }

  Widget _buildBackButton(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).pop(),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: theme.isDark ? null : Colors.grey.shade100,
          gradient: theme.isDark
              ? LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white.withOpacity(0.2),
                    Colors.white.withOpacity(0.1),
                  ],
                )
              : null,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: theme.isDark
                ? Colors.white.withOpacity(0.3)
                : Colors.grey.withOpacity(0.3),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(theme.isDark ? 0.2 : 0.05),
              blurRadius: theme.isDark ? 8 : 4,
              offset: Offset(0, theme.isDark ? 4 : 2),
            ),
          ],
        ),
        child: Icon(
          Icons.arrow_back,
          color: theme.isDark ? Colors.white : theme.primaryText,
          size: 24,
        ),
      ),
    );
  }
}