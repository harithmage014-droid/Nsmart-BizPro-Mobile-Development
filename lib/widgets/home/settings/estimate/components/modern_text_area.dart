import 'package:flutter/material.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';

/// Modern themed multiline text area
class ModernTextArea extends StatelessWidget {
  final String label;
  final String value;
  final ValueChanged<String> onChanged;
  final AppTheme theme;
  final int maxLines;
  final String? helperText;

  const ModernTextArea({
    Key? key,
    required this.label,
    required this.value,
    required this.onChanged,
    required this.theme,
    this.maxLines = 5,
    this.helperText,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (helperText != null) ...[
            Text(
              helperText!,
              style: TextStyle(
                color: theme.isDark
                    ? Colors.white.withOpacity(0.6)
                    : theme.secondaryText,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 12),
          ],
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: theme.isDark
                  ? Colors.white.withOpacity(0.05)
                  : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: theme.isDark
                    ? Colors.white.withOpacity(0.1)
                    : Colors.grey.shade300,
              ),
            ),
            child: TextField(
              controller: TextEditingController(text: value)
                ..selection = TextSelection.collapsed(offset: value.length),
              onChanged: onChanged,
              maxLines: maxLines,
              style: TextStyle(
                color: theme.isDark ? Colors.white : theme.primaryText,
                fontSize: 16,
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: 'Enter $label...',
                hintStyle: TextStyle(
                  color: theme.isDark
                      ? Colors.white.withOpacity(0.3)
                      : Colors.grey.shade400,
                ),
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
        ],
      ),
    );
  }
}