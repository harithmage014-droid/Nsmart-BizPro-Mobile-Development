import 'package:flutter/material.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';

//App bar for App Theme screen
class AppThemeAppBar extends StatelessWidget {
  const AppThemeAppBar({
    Key? key,
    required this.theme,
  }) : super(key: key);

  final AppTheme theme;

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
          _buildTitle(),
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
          boxShadow: theme.isDark
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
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

  Widget _buildTitle() {
    return Expanded(
      child: Center(
        child: Text(
          'App Theme',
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
                    ),
                  ]
                : null,
          ),
        ),
      ),
    );
  }
}