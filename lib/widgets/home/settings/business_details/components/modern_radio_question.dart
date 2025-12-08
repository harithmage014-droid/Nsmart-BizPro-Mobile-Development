import 'package:flutter/material.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';

/// Modern themed radio button question (Yes/No)
class ModernRadioQuestion extends StatelessWidget {
  final String question;
  final bool value;
  final ValueChanged<bool> onChanged;
  final AppTheme theme;

  const ModernRadioQuestion({
    Key? key,
    required this.question,
    required this.value,
    required this.onChanged,
    required this.theme,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            question,
            style: TextStyle(
              color: theme.isDark
                  ? Colors.white.withOpacity(0.6)
                  : theme.primaryText.withOpacity(0.5),
              fontSize: 12,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: RadioListTile<bool>(
                  title: Text(
                    'Yes',
                    style: TextStyle(
                      color: theme.isDark ? Colors.white : theme.primaryText,
                      fontSize: 16,
                    ),
                  ),
                  value: true,
                  groupValue: value,
                  onChanged: (val) => onChanged(val ?? false),
                  activeColor: theme.mediumPurple,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              Expanded(
                child: RadioListTile<bool>(
                  title: Text(
                    'No',
                    style: TextStyle(
                      color: theme.isDark ? Colors.white : theme.primaryText,
                      fontSize: 16,
                    ),
                  ),
                  value: false,
                  groupValue: value,
                  onChanged: (val) => onChanged(val ?? false),
                  activeColor: theme.mediumPurple,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}