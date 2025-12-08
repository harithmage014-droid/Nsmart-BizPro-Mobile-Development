import 'package:equatable/equatable.dart';
import 'dart:io';

/// Model class for app appearance settings
class AppAppearanceSettings {
  final bool royalModeEnabled;
  final String defaultHomeView;
  final String? backgroundImagePath;

  const AppAppearanceSettings({
    this.royalModeEnabled = false,
    this.defaultHomeView = 'MapView',
    this.backgroundImagePath,
  });

  AppAppearanceSettings copyWith({
    bool? royalModeEnabled,
    String? defaultHomeView,
    String? backgroundImagePath,
    bool clearBackgroundImage = false,
  }) {
    return AppAppearanceSettings(
      royalModeEnabled: royalModeEnabled ?? this.royalModeEnabled,
      defaultHomeView: defaultHomeView ?? this.defaultHomeView,
      backgroundImagePath: clearBackgroundImage ? null : (backgroundImagePath ?? this.backgroundImagePath),
    );
  }

  File? get backgroundImage {
    if (backgroundImagePath != null) {
      return File(backgroundImagePath!);
    }
    return null;
  }
}

/// Base class for all app appearance states
abstract class AppAppearanceState extends Equatable {
  final AppAppearanceSettings settings;

  const AppAppearanceState(this.settings);

  @override
  List<Object?> get props => [
    settings.royalModeEnabled,
    settings.defaultHomeView,
    settings.backgroundImagePath,
  ];
}

/// Initial state
class AppAppearanceInitial extends AppAppearanceState {
  const AppAppearanceInitial()
      : super(const AppAppearanceSettings());
}

/// State when settings are being loaded
class AppAppearanceLoading extends AppAppearanceState {
  const AppAppearanceLoading(AppAppearanceSettings settings) : super(settings);
}

/// State when settings have been successfully loaded/updated
class AppAppearanceLoaded extends AppAppearanceState {
  const AppAppearanceLoaded(AppAppearanceSettings settings) : super(settings);
}

/// State when an error occurs
class AppAppearanceError extends AppAppearanceState {
  final String message;

  const AppAppearanceError(AppAppearanceSettings settings, this.message)
      : super(settings);

  @override
  List<Object?> get props => [
    settings.royalModeEnabled,
    settings.defaultHomeView,
    settings.backgroundImagePath,
    message,
  ];
}