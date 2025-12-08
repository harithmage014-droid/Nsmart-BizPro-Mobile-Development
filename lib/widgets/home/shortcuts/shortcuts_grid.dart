import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_bloc.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_state.dart';
import 'dart:ui';

/// Theme-aware Shortcuts Grid - Adapts to light and dark themes
class ShortcutsGrid extends StatelessWidget {
  final Function(String)? onShortcutTap;

  const ShortcutsGrid({Key? key, this.onShortcutTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, state) {
        final theme = state.currentTheme;
        
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              // Light theme: White card | Dark theme: Gradient
              color: theme.isDark ? null : Colors.white,
              gradient: theme.isDark
                  ? LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        theme.darkPurple.withOpacity(0.85),
                        theme.mediumPurple.withOpacity(0.75),
                        theme.darkPurple.withOpacity(0.9),
                      ],
                      stops: const [0.0, 0.5, 1.0],
                    )
                  : null,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: theme.isDark
                    ? Colors.white.withOpacity(0.2)
                    : Colors.grey.withOpacity(0.2),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: theme.isDark
                      ? theme.darkPurple.withOpacity(0.4)
                      : Colors.black.withOpacity(0.08),
                  blurRadius: theme.isDark ? 20 : 10,
                  offset: Offset(0, theme.isDark ? 10 : 4),
                  spreadRadius: theme.isDark ? 2 : 0,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: theme.isDark
                            ? Colors.white.withOpacity(0.15)
                            : theme.mediumPurple.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: theme.isDark
                              ? Colors.white.withOpacity(0.3)
                              : theme.mediumPurple.withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                      child: Icon(
                        Icons.apps,
                        color: theme.isDark ? Colors.white : theme.mediumPurple,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'Shortcuts',
                      style: TextStyle(
                        color: theme.primaryText,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1.4,
                  children: [
                    _buildShortcutCard(
                      'Calendar',
                      Icons.calendar_today_outlined,
                      'calendar',
                      theme,
                    ),
                    _buildShortcutCard(
                      'Dashboard',
                      Icons.dashboard_outlined,
                      'dashboard',
                      theme,
                    ),
                    _buildShortcutCard(
                      'Estimates',
                      Icons.description_outlined,
                      'estimates',
                      theme,
                    ),
                    _buildShortcutCard(
                      'Time Clock',
                      Icons.access_time_outlined,
                      'timeclock',
                      theme,
                    ),
                    _buildShortcutCard(
                      'Customers',
                      Icons.people_outline,
                      'customers',
                      theme,
                    ),
                    _buildShortcutCard(
                      'Work Order',
                      Icons.work_outline,
                      'workorder',
                      theme,
                    ),
                    _buildShortcutCard(
                      'Route Planner',
                      Icons.route_outlined,
                      'routeplanner',
                      theme,
                    ),
                    _buildShortcutCard(
                      'More',
                      Icons.more_horiz,
                      'more',
                      theme,
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildShortcutCard(String label, IconData icon, String key, dynamic theme) {
    return GestureDetector(
      onTap: () => onShortcutTap?.call(key),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          // Light theme: Light gray card | Dark theme: Gradient
          color: theme.isDark ? null : Colors.grey.shade50,
          gradient: theme.isDark
              ? LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white.withOpacity(0.15),
                    Colors.white.withOpacity(0.05),
                  ],
                )
              : null,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: theme.isDark
                ? Colors.white.withOpacity(0.25)
                : Colors.grey.withOpacity(0.2),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: theme.isDark
                  ? Colors.black.withOpacity(0.2)
                  : Colors.black.withOpacity(0.05),
              blurRadius: theme.isDark ? 12 : 6,
              offset: Offset(0, theme.isDark ? 4 : 2),
            ),
          ],
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: theme.isDark
                      ? Colors.white.withOpacity(0.1)
                      : theme.mediumPurple.withOpacity(0.1),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: theme.isDark
                        ? Colors.white.withOpacity(0.2)
                        : theme.mediumPurple.withOpacity(0.3),
                    width: 1.5,
                  ),
                ),
                child: Icon(
                  icon,
                  color: theme.isDark ? Colors.white : theme.mediumPurple,
                  size: 26,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                label,
                style: TextStyle(
                  color: theme.primaryText,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.3,
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}