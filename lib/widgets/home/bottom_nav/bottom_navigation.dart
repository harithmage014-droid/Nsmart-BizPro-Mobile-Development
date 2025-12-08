import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_bloc.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_state.dart';
import 'dart:ui';

/// Theme-aware Bottom Navigation - Adapts to light and dark themes
class CustomBottomNavigation extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemSelected;

  const CustomBottomNavigation({
    Key? key,
    required this.selectedIndex,
    required this.onItemSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, state) {
        final theme = state.currentTheme;
        
        return Container(
          decoration: BoxDecoration(
            // Light theme: White with top border | Dark theme: Gradient
            color: theme.isDark ? null : Colors.white,
            gradient: theme.isDark
                ? LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      theme.mediumPurple.withOpacity(0.95),
                      theme.darkPurple.withOpacity(0.98),
                    ],
                  )
                : null,
            border: Border(
              top: BorderSide(
                color: theme.isDark
                    ? Colors.white.withOpacity(0.1)
                    : Colors.grey.withOpacity(0.2),
                width: 1,
              ),
            ),
            boxShadow: [
              BoxShadow(
                color: theme.isDark
                    ? theme.darkPurple.withOpacity(0.5)
                    : Colors.black.withOpacity(0.05),
                blurRadius: theme.isDark ? 20 : 10,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildNavItem(Icons.rss_feed, 'Feed', 0, theme),
                  _buildNavItem(Icons.chat_bubble_outline, 'Chat', 1, theme),
                  _buildNavItem(Icons.phone_outlined, 'Phone', 2, theme),
                  _buildNavItem(Icons.person_outline, 'Customer', 3, theme),
                  _buildNavItem(Icons.language, 'Website', 4, theme),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index, dynamic theme) {
    final isSelected = selectedIndex == index;
    
    return GestureDetector(
      onTap: () => onItemSelected(index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          // Selected item background
          color: isSelected
              ? (theme.isDark
                  ? Colors.white.withOpacity(0.15)
                  : theme.mediumPurple.withOpacity(0.1))
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: isSelected
              ? Border.all(
                  color: theme.isDark
                      ? Colors.white.withOpacity(0.3)
                      : theme.mediumPurple.withOpacity(0.3),
                  width: 1,
                )
              : null,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected
                  ? (theme.isDark ? Colors.white : theme.mediumPurple)
                  : theme.secondaryText,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected
                    ? (theme.isDark ? Colors.white : theme.mediumPurple)
                    : theme.secondaryText,
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}