import 'package:flutter/material.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';

/// Modern themed text field for business details form
class ModernTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final AppTheme theme;
  final TextInputType? keyboardType;
  final int maxLines;

  const ModernTextField({
    Key? key,
    required this.label,
    required this.controller,
    required this.theme,
    this.keyboardType,
    this.maxLines = 1,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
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
            maxLines: maxLines,
            style: TextStyle(
              color: theme.isDark ? Colors.white : theme.primaryText,
              fontSize: 16,
            ),
            decoration: InputDecoration(
              filled: true,
              fillColor: theme.isDark
                  ? Colors.white.withOpacity(0.05)
                  : Colors.white,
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
      ),
    );
  }
}