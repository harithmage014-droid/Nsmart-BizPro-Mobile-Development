import 'package:equatable/equatable.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';

/// Base class for all theme states
abstract class ThemeState extends Equatable {
  final AppTheme currentTheme;

  const ThemeState(this.currentTheme);

  @override
  List<Object> get props => [currentTheme.id];
}

/// Initial state while loading theme
class ThemeInitial extends ThemeState {
  const ThemeInitial() : super(AppThemes.lightTheme); // Light theme default
}

/// State when theme is being loaded from storage
class ThemeLoading extends ThemeState {
  const ThemeLoading(AppTheme theme) : super(theme);
}

/// State when theme has been successfully loaded/changed
class ThemeLoaded extends ThemeState {
  const ThemeLoaded(AppTheme theme) : super(theme);
}

/// State when theme change/load has failed (optional, for error handling)
class ThemeError extends ThemeState {
  final String message;

  const ThemeError(AppTheme theme, this.message) : super(theme);

  @override
  List<Object> get props => [currentTheme.id, message];
}