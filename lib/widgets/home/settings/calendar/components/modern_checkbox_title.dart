import 'package:flutter/material.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';

/// Modern themed checkbox list tile
class ModernCheckboxTile extends StatelessWidget {
  final String title;
  final bool value;
  final ValueChanged<bool?> onChanged;
  final AppTheme theme;

  const ModernCheckboxTile({
    Key? key,
    required this.title,
    required this.value,
    required this.onChanged,
    required this.theme,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      decoration: BoxDecoration(
        color: theme.isDark
            ? Colors.white.withOpacity(0.05)
            : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: theme.isDark
              ? Colors.white.withOpacity(0.1)
              : Colors.grey.shade300,
          width: 1,
        ),
      ),
      child: CheckboxListTile(
        title: Text(
          title,
          style: TextStyle(
            color: theme.isDark ? Colors.white : theme.primaryText,
            fontSize: 16,
          ),
        ),
        value: value,
        onChanged: onChanged,
        activeColor: theme.mediumPurple,
        checkColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        controlAffinity: ListTileControlAffinity.leading,
      ),
    );
  }
}