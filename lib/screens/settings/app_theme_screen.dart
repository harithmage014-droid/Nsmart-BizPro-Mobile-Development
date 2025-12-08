import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_bloc.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_state.dart';
import 'package:nsmart_dashboard/widgets/home/settings/app_theme/components/app_theme_app_bar.dart';
import 'package:nsmart_dashboard/widgets/home/settings/app_theme/sections/theme_list_section.dart';

//App Theme selection screen
class AppThemeScreen extends StatelessWidget {
  const AppThemeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, state) {
        final currentTheme = state.currentTheme;

        return Scaffold(
          body: Container(
            decoration: BoxDecoration(
              color: currentTheme.isDark ? null : Colors.white,
              gradient: currentTheme.isDark ? currentTheme.primaryGradient : null,
            ),
            child: SafeArea(
              child: Column(
                children: [
                  AppThemeAppBar(theme: currentTheme),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      children: [
                        ThemeListSection(currentTheme: currentTheme),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}