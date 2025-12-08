import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_bloc.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_state.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final GlobalKey<ScaffoldState>? scaffoldKey;

  const CustomAppBar({
    Key? key,
    required this.title,
    this.scaffoldKey,
  }) : super(key: key);

  @override
  Size get preferredSize => const Size.fromHeight(70); // Increased from kToolbarHeight (56) to 70

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, state) {
        final theme = state.currentTheme;
        
        return Container(
          decoration: BoxDecoration(
            // Light theme: White with bottom border | Dark theme: Gradient
            color: theme.isDark ? null : Colors.white,
            gradient: theme.isDark
                ? LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      theme.gradientStart,
                      theme.gradientMiddle,
                      theme.gradientEnd,
                    ],
                  )
                : null,
            border: theme.isDark
                ? null
                : Border(
                    bottom: BorderSide(
                      color: Colors.grey.withOpacity(0.2),
                      width: 1,
                    ),
                  ),
            boxShadow: [
              BoxShadow(
                color: theme.isDark
                    ? theme.darkPurple.withOpacity(0.3)
                    : Colors.black.withOpacity(0.05),
                blurRadius: theme.isDark ? 15 : 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            toolbarHeight: 70, // Match the preferredSize
            // Left side - Menu button and Business icon together
            leading: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8), // Add vertical padding
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: Icon(
                      Icons.menu,
                      color: theme.primaryText,
                      size: 28,
                    ),
                    onPressed: () {
                      scaffoldKey?.currentState?.openDrawer();
                    },
                  ),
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
                        width: 1.5,
                      ),
                    ),
                    child: Icon(
                      Icons.business_center,
                      color: theme.isDark ? Colors.white : theme.mediumPurple,
                      size: 20,
                    ),
                  ),
                ],
              ),
            ),
            leadingWidth: 100, // Width for both menu and business icon
            // Centered title
            title: Center(
              child: Text(
                title,
                style: TextStyle(
                  color: theme.primaryText,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            centerTitle: true,
            // Right side - Action buttons
            actions: [
              // Cloud icon button
              Container(
                margin: const EdgeInsets.only(right: 8),
                decoration: BoxDecoration(
                  color: theme.isDark
                      ? Colors.white.withOpacity(0.1)
                      : theme.mediumPurple.withOpacity(0.1),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: theme.isDark
                        ? Colors.white.withOpacity(0.2)
                        : theme.mediumPurple.withOpacity(0.2),
                    width: 1,
                  ),
                ),
                child: IconButton(
                  icon: Icon(
                    Icons.cloud_outlined,
                    color: theme.isDark ? Colors.white : theme.mediumPurple,
                    size: 20,
                  ),
                  onPressed: () {
                    // Handle cloud sync
                  },
                ),
              ),
              // Calendar icon button
              Container(
                margin: const EdgeInsets.only(right: 12),
                decoration: BoxDecoration(
                  color: theme.isDark
                      ? Colors.white.withOpacity(0.1)
                      : theme.mediumPurple.withOpacity(0.1),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: theme.isDark
                        ? Colors.white.withOpacity(0.2)
                        : theme.mediumPurple.withOpacity(0.2),
                    width: 1,
                  ),
                ),
                child: IconButton(
                  icon: Icon(
                    Icons.calendar_today_outlined,
                    color: theme.isDark ? Colors.white : theme.mediumPurple,
                    size: 20,
                  ),
                  onPressed: () {
                    // Handle calendar
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}