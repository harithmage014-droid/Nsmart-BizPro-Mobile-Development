import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'theme_event.dart';
import 'theme_state.dart';

/// BLoC that manages theme state and handles theme-related events
class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  static const String _themeKey = 'selected_theme';

  ThemeBloc() : super(const ThemeInitial()) {
    // Register event handlers
    on<LoadTheme>(_onLoadTheme);
    on<ChangeTheme>(_onChangeTheme);
  }

  /// Handle LoadTheme event - loads saved theme from SharedPreferences
  Future<void> _onLoadTheme(
    LoadTheme event,
    Emitter<ThemeState> emit,
  ) async {
    try {
      emit(ThemeLoading(state.currentTheme));
      
      final prefs = await SharedPreferences.getInstance();
      final themeId = prefs.getString(_themeKey);
      
      final theme = themeId != null 
          ? AppThemes.getThemeById(themeId)
          : AppThemes.lightTheme; // Light theme as default
      
      emit(ThemeLoaded(theme));
    } catch (e) {
      emit(ThemeError(
        state.currentTheme,
        'Failed to load theme: $e',
      ));
    }
  }

  /// Handle ChangeTheme event - changes current theme and saves to storage
  Future<void> _onChangeTheme(
    ChangeTheme event,
    Emitter<ThemeState> emit,
  ) async {
    try {
      emit(ThemeLoaded(event.theme));
      
      // Save theme preference
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_themeKey, event.theme.id);
    } catch (e) {
      emit(ThemeError(
        state.currentTheme,
        'Failed to save theme: $e',
      ));
    }
  }
}