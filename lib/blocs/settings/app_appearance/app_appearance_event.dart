import 'package:equatable/equatable.dart';
import 'dart:io';

/// Base class for all app appearance events
abstract class AppAppearanceEvent extends Equatable {
  const AppAppearanceEvent();

  @override
  List<Object?> get props => [];
}

/// Event to load saved app appearance settings
class LoadAppearanceSettings extends AppAppearanceEvent {
  const LoadAppearanceSettings();
}

/// Event to toggle Royal Mode
class ToggleRoyalMode extends AppAppearanceEvent {
  final bool enabled;

  const ToggleRoyalMode(this.enabled);

  @override
  List<Object?> get props => [enabled];
}

/// Event to change default home view
class ChangeHomeView extends AppAppearanceEvent {
  final String homeView;

  const ChangeHomeView(this.homeView);

  @override
  List<Object?> get props => [homeView];
}

/// Event to upload home screen background image
class UploadBackgroundImage extends AppAppearanceEvent {
  final File imageFile;

  const UploadBackgroundImage(this.imageFile);

  @override
  List<Object?> get props => [imageFile.path];
}

/// Event to remove home screen background image
class RemoveBackgroundImage extends AppAppearanceEvent {
  const RemoveBackgroundImage();
}