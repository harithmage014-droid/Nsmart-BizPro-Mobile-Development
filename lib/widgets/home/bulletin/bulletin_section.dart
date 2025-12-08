import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_bloc.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_state.dart';
import 'dart:ui';

/// Theme-aware Bulletin Section - Adapts to light and dark themes
class BulletinSection extends StatefulWidget {
  const BulletinSection({Key? key}) : super(key: key);

  @override
  State<BulletinSection> createState() => _BulletinSectionState();
}

class _BulletinSectionState extends State<BulletinSection> {
  int _selectedTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, state) {
        final theme = state.currentTheme;
        
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8), // Reduced from 16 to 8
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
                if (theme.isDark)
                  BoxShadow(
                    color: theme.lightPurple.withOpacity(0.2),
                    blurRadius: 15,
                    offset: const Offset(-5, -5),
                  ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    // Icon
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
                        Icons.event_note,
                        color: theme.isDark ? Colors.white : theme.mediumPurple,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'Bulletin',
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
                _buildTabs(theme),
                const SizedBox(height: 16),
                _buildBulletinCard(theme),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTabs(dynamic theme) {
    return Row(
      children: [
        Expanded(
          child: _buildTab('Daily Planner', index: 0, theme: theme),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildTab('My Planner', index: 1, theme: theme),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildTab('News', index: 2, theme: theme),
        ),
      ],
    );
  }

  Widget _buildTab(String label, {required int index, required dynamic theme}) {
    final isActive = _selectedTabIndex == index;
    
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTabIndex = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          // Active tab styling
          color: isActive
              ? (theme.isDark ? Colors.white : theme.mediumPurple)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isActive
                ? (theme.isDark ? Colors.white.withOpacity(0.5) : theme.mediumPurple)
                : (theme.isDark ? Colors.white.withOpacity(0.3) : Colors.grey.withOpacity(0.3)),
            width: isActive ? 2 : 1,
          ),
          boxShadow: isActive
              ? [
                  BoxShadow(
                    color: theme.isDark
                        ? Colors.white.withOpacity(0.3)
                        : theme.mediumPurple.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              // Active: theme color text on light, white text on dark
              // Inactive: gray text
              color: isActive
                  ? (theme.isDark ? theme.mediumPurple : Colors.white)
                  : theme.secondaryText,
              fontSize: 13,
              fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
              letterSpacing: 0.3,
            ),
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  }

  Widget _buildBulletinCard(dynamic theme) {
    return Container(
      constraints: const BoxConstraints(
        minHeight: 180,
      ),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        // Inner card styling
        color: theme.isDark ? null : Colors.grey.shade50,
        gradient: theme.isDark
            ? LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withOpacity(0.15),
                  Colors.white.withOpacity(0.08),
                ],
              )
            : null,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: theme.isDark
              ? Colors.white.withOpacity(0.25)
              : Colors.grey.withOpacity(0.2),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: theme.isDark
                ? Colors.black.withOpacity(0.15)
                : Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildDateCard(theme),
          const SizedBox(width: 18),
          Expanded(
            child: _buildServiceDetails(theme),
          ),
          const SizedBox(width: 14),
          _buildProfileButton(theme),
        ],
      ),
    );
  }

  Widget _buildDateCard(dynamic theme) {
    return Container(
      constraints: const BoxConstraints(
        minHeight: 160,
      ),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white,
            Colors.white.withOpacity(0.95),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: theme.isDark
              ? Colors.white.withOpacity(0.5)
              : Colors.grey.withOpacity(0.3),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: theme.isDark
                ? theme.darkPurple.withOpacity(0.2)
                : Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Thu',
            style: TextStyle(
              color: theme.darkPurple,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '04',
            style: TextStyle(
              color: theme.mediumPurple,
              fontSize: 36,
              fontWeight: FontWeight.bold,
              height: 1,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'December',
            style: TextStyle(
              color: theme.darkPurple,
              fontSize: 10,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: theme.lightPurple.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                Text(
                  'SCHEDULED',
                  style: TextStyle(
                    color: theme.darkPurple,
                    fontSize: 8,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '10:00a - 12:00p',
                  style: TextStyle(
                    color: theme.mediumPurple,
                    fontSize: 9,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceDetails(dynamic theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'SERVICE-00771:',
          style: TextStyle(
            color: theme.primaryText,
            fontSize: 14,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Essential Security System',
          style: TextStyle(
            color: theme.secondaryText,
            fontSize: 12,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.3,
          ),
        ),
        const SizedBox(height: 14),
        _buildDetailRow(Icons.person_outline, 'Shelley & Herbert Manigualt', theme),
        const SizedBox(height: 8),
        _buildDetailRow(Icons.phone_outlined, '(251) 666-7961', theme),
        const SizedBox(height: 8),
        _buildDetailRow(Icons.location_on_outlined, '1701 Pine Forest Court\nMobile, AL 36609', theme),
        const SizedBox(height: 8),
        _buildDetailRow(Icons.attach_money, '0.00', theme),
      ],
    );
  }

  Widget _buildDetailRow(IconData icon, String text, dynamic theme) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          color: theme.isDark ? Colors.white.withOpacity(0.7) : theme.mediumPurple.withOpacity(0.7),
          size: 14,
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              color: theme.secondaryText,
              fontSize: 11,
              fontWeight: FontWeight.w400,
              height: 1.3,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProfileButton(dynamic theme) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: theme.isDark ? Colors.white : theme.mediumPurple,
        shape: BoxShape.circle,
        border: Border.all(
          color: theme.isDark
              ? Colors.white.withOpacity(0.5)
              : theme.mediumPurple,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: theme.isDark
                ? theme.darkPurple.withOpacity(0.3)
                : theme.mediumPurple.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Icon(
        Icons.person,
        color: theme.isDark ? theme.mediumPurple : Colors.white,
        size: 20,
      ),
    );
  }
}