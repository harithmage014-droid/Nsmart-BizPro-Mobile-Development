import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app_appearance_event.dart';
import 'app_appearance_state.dart';

/// BLoC that manages app appearance settings
class AppAppearanceBloc extends Bloc<AppAppearanceEvent, AppAppearanceState> {
  static const String _royalModeKey = 'royal_mode_enabled';
  static const String _homeViewKey = 'default_home_view';
  static const String _backgroundImageKey = 'background_image_path';

  AppAppearanceBloc() : super(const AppAppearanceInitial()) {
    // Register event handlers
    on<LoadAppearanceSettings>(_onLoadSettings);
    on<ToggleRoyalMode>(_onToggleRoyalMode);
    on<ChangeHomeView>(_onChangeHomeView);
    on<UploadBackgroundImage>(_onUploadBackgroundImage);
    on<RemoveBackgroundImage>(_onRemoveBackgroundImage);
  }

  /// Handle LoadAppearanceSettings event
  Future<void> _onLoadSettings(
    LoadAppearanceSettings event,
    Emitter<AppAppearanceState> emit,
  ) async {
    try {
      emit(AppAppearanceLoading(state.settings));

      final prefs = await SharedPreferences.getInstance();
      
      final royalMode = prefs.getBool(_royalModeKey) ?? false;
      final homeView = prefs.getString(_homeViewKey) ?? 'MapView';
      final imagePath = prefs.getString(_backgroundImageKey);

      final settings = AppAppearanceSettings(
        royalModeEnabled: royalMode,
        defaultHomeView: homeView,
        backgroundImagePath: imagePath,
      );

      emit(AppAppearanceLoaded(settings));
    } catch (e) {
      emit(AppAppearanceError(
        state.settings,
        'Failed to load appearance settings: $e',
      ));
    }
  }

  /// Handle ToggleRoyalMode event
  Future<void> _onToggleRoyalMode(
    ToggleRoyalMode event,
    Emitter<AppAppearanceState> emit,
  ) async {
    try {
      final updatedSettings = state.settings.copyWith(
        royalModeEnabled: event.enabled,
      );

      emit(AppAppearanceLoaded(updatedSettings));

      // Save to storage
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_royalModeKey, event.enabled);
    } catch (e) {
      emit(AppAppearanceError(
        state.settings,
        'Failed to toggle royal mode: $e',
      ));
    }
  }

  /// Handle ChangeHomeView event
  Future<void> _onChangeHomeView(
    ChangeHomeView event,
    Emitter<AppAppearanceState> emit,
  ) async {
    try {
      final updatedSettings = state.settings.copyWith(
        defaultHomeView: event.homeView,
      );

      emit(AppAppearanceLoaded(updatedSettings));

      // Save to storage
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_homeViewKey, event.homeView);
    } catch (e) {
      emit(AppAppearanceError(
        state.settings,
        'Failed to change home view: $e',
      ));
    }
  }

  /// Handle UploadBackgroundImage event
  Future<void> _onUploadBackgroundImage(
    UploadBackgroundImage event,
    Emitter<AppAppearanceState> emit,
  ) async {
    try {
      final updatedSettings = state.settings.copyWith(
        backgroundImagePath: event.imageFile.path,
      );

      emit(AppAppearanceLoaded(updatedSettings));

      // Save to storage
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_backgroundImageKey, event.imageFile.path);
    } catch (e) {
      emit(AppAppearanceError(
        state.settings,
        'Failed to upload background image: $e',
      ));
    }
  }

  /// Handle RemoveBackgroundImage event
  Future<void> _onRemoveBackgroundImage(
    RemoveBackgroundImage event,
    Emitter<AppAppearanceState> emit,
  ) async {
    try {
      final updatedSettings = state.settings.copyWith(
        clearBackgroundImage: true,
      );

      emit(AppAppearanceLoaded(updatedSettings));

      // Remove from storage
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_backgroundImageKey);
    } catch (e) {
      emit(AppAppearanceError(
        state.settings,
        'Failed to remove background image: $e',
      ));
    }
  }
}