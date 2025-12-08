import 'package:flutter/material.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';
import 'package:nsmart_dashboard/widgets/home/settings/app_theme/components/theme_option_item.dart';

//Theme list section widget
class ThemeListSection extends StatelessWidget {
  const ThemeListSection({
    Key? key,
    required this.currentTheme,
  }) : super(key: key);

  final AppTheme currentTheme;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeader(),
        const SizedBox(height: 8),
        _buildThemeList(),
      ],
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Text(
        'Choose your theme',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: currentTheme.isDark ? Colors.white : Colors.black87,
        ),
      ),
    );
  }

  Widget _buildThemeList() {
    return Column(
      children: AppThemes.selectableThemes.map((theme) {
        final isSelected = theme.id == currentTheme.id;
        return ThemeOptionItem(
          theme: theme,
          isSelected: isSelected,
        );
      }).toList(),
    );
  }
}