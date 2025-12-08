import 'package:flutter/material.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';

/// Compact text field without margin (for use in Row/Column)
class CompactTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final AppTheme theme;
  final TextInputType? keyboardType;

  const CompactTextField({
    Key? key,
    required this.label,
    required this.controller,
    required this.onChanged,
    required this.theme,
    this.keyboardType,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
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
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          onChanged: onChanged,
          style: TextStyle(
            color: theme.isDark ? Colors.white : theme.primaryText,
            fontSize: 16,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: theme.isDark ? Colors.white.withOpacity(0.05) : Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: theme.isDark
                    ? Colors.white.withOpacity(0.1)
                    : Colors.grey.shade300,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: theme.isDark
                    ? Colors.white.withOpacity(0.1)
                    : Colors.grey.shade300,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: theme.mediumPurple,
                width: 2,
              ),
            ),
          ),
        ),
      ],
    );
  }
}