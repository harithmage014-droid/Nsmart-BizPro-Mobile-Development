import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_bloc.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_state.dart';

class CustomDrawerHeader extends StatelessWidget {
  const CustomDrawerHeader({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, state) {
        final theme = state.currentTheme;
        
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
          decoration: BoxDecoration(
            // Light theme: White/light background | Dark theme: Gradient
            color: theme.isDark ? null : Colors.grey.shade50,
            gradient: theme.isDark ? theme.drawerGradient : null,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Stack to overlay badge on logo - NO GAPS
              Stack(
                clipBehavior: Clip.none,
                children: [
                  // Logo with transparent background - BIGGER
                  Container(
                    width: double.infinity,
                    height: 260,
                    child: Image.asset(
                      'assets/images/bizprocall_logo_transparent.png',
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return Center(
                          child: Text(
                            'BIZPROCALL',
                            style: TextStyle(
                              color: theme.isDark ? Colors.white : theme.mediumPurple,
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 2,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  // Badge positioned at bottom center of logo
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        decoration: BoxDecoration(
                          // Light theme: White badge with shadow | Dark theme: White transparent badge
                          color: theme.isDark 
                              ? null 
                              : Colors.white,
                          gradient: theme.isDark
                              ? LinearGradient(
                                  colors: [
                                    Colors.white.withOpacity(0.25),
                                    Colors.white.withOpacity(0.15),
                                  ],
                                )
                              : null,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: theme.isDark
                                ? Colors.white.withOpacity(0.3)
                                : Colors.grey.shade200,
                            width: 1.5,
                          ),
                          boxShadow: theme.isDark
                              ? null
                              : [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 12,
                                    offset: const Offset(0, 4),
                                  ),
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.05),
                                    blurRadius: 6,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                        ),
                        child: Text(
                          'Service CRM',
                          style: TextStyle(
                            color: theme.isDark 
                                ? Colors.white 
                                : theme.mediumPurple, // Blue text on light theme
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1.0,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16), // Padding below badge
            ],
          ),
        );
      },
    );
  }
}