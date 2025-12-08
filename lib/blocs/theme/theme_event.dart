import 'package:equatable/equatable.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';

/// Base class for all theme events
abstract class ThemeEvent extends Equatable {
  const ThemeEvent();

  @override
  List<Object> get props => [];
}

/// Event to load the saved theme from storage
class LoadTheme extends ThemeEvent {
  const LoadTheme();
}

/// Event to change the current theme
class ChangeTheme extends ThemeEvent {
  final AppTheme theme;

  const ChangeTheme(this.theme);

  @override
  List<Object> get props => [theme.id];
}