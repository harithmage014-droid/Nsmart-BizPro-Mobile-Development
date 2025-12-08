import 'package:flutter/material.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';

//Section header for Settings screen
class SettingsSectionHeader extends StatelessWidget {
  final String title;
  final AppTheme theme;

  const SettingsSectionHeader({
    Key? key,
    required this.title,
    required this.theme,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 20,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: theme.isDark
                    ? [Colors.white, Colors.white.withOpacity(0.3)]
                    : [theme.mediumPurple, theme.lightPurple],
              ),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            title,
            style: TextStyle(
              color: theme.isDark
                  ? Colors.white.withOpacity(0.7)
                  : theme.primaryText.withOpacity(0.6),
              fontSize: 13,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}