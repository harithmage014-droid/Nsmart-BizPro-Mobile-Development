import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'dart:ui';
import 'package:nsmart_dashboard/models/app_theme.dart';

/// App bar for Work Order Settings screen
class WorkOrderSettingsAppBar extends StatelessWidget {
  final AppTheme theme;

  const WorkOrderSettingsAppBar({
    Key? key,
    required this.theme,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: theme.isDark ? null : Colors.white.withOpacity(0.7),
        border: theme.isDark
            ? null
            : Border(
                bottom: BorderSide(
                  color: Colors.white.withOpacity(0.5),
                  width: 1,
                ),
              ),
      ),
      child: ClipRRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: theme.isDark ? 0 : 10,
            sigmaY: theme.isDark ? 0 : 10,
          ),
          child: Row(
            children: [
              GestureDetector(
                onTap: () => context.pop(),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: theme.isDark ? null : Colors.white.withOpacity(0.7),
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
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black
                            .withOpacity(theme.isDark ? 0.2 : 0.05),
                        blurRadius: theme.isDark ? 8 : 4,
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
              ),
              Expanded(
                child: Center(
                  child: Text(
                    'Work Order Settings',
                    style: TextStyle(
                      color: theme.isDark ? Colors.white : theme.primaryText,
                      fontSize: 20,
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
              ),
              const SizedBox(width: 48),
            ],
          ),
        ),
      ),
    );
  }
}