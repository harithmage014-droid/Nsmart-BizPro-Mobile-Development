import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/app_appearance/app_appearance_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/app_appearance/app_appearance_event.dart';
import 'package:nsmart_dashboard/blocs/settings/app_appearance/app_appearance_state.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_bloc.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_event.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_state.dart';
import 'package:nsmart_dashboard/widgets/home/settings/app_appearance/modern_dropdown_card.dart';
import 'package:nsmart_dashboard/widgets/home/settings/app_appearance/modern_image_upload_card.dart';
import 'package:nsmart_dashboard/widgets/home/settings/app_appearance/modern_switch_card.dart';
import 'package:nsmart_dashboard/widgets/home/settings/app_appearance/components/appearance_app_bar.dart';
import 'package:nsmart_dashboard/widgets/home/settings/app_appearance/components/image_upload_handler.dart';
import 'package:nsmart_dashboard/widgets/home/settings/app_appearance/components/message_helper.dart';
import 'package:nsmart_dashboard/widgets/home/settings/shared/modern_section_header.dart';
import '../../models/app_theme.dart';
import 'package:image_picker/image_picker.dart';

class AppAppearanceScreen extends StatefulWidget {
  const AppAppearanceScreen({Key? key}) : super(key: key);

  @override
  State<AppAppearanceScreen> createState() => _AppAppearanceScreenState();
}

class _AppAppearanceScreenState extends State<AppAppearanceScreen> {
  final ImagePicker _imagePicker = ImagePicker();
  late ImageUploadHandler _imageUploadHandler;
  static const List<String> _homeViewOptions = [
    'MapView',
    'ListView',
    'GridView',
    'CalendarView',
  ];

  @override
  void initState() {
    super.initState();
    _imageUploadHandler = ImageUploadHandler(
      context: context,
      imagePicker: _imagePicker,
    );
    
//Load saved appearance settings
    context.read<AppAppearanceBloc>().add(const LoadAppearanceSettings());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, themeState) {
        final theme = themeState.currentTheme;
        final bool darkModeEnabled = theme.isDark;
        
        return Scaffold(
          body: Container(
            decoration: BoxDecoration(
              gradient: _buildBackgroundGradient(theme),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  AppearanceAppBar(theme: theme),
                  Expanded(
                    child: BlocBuilder<AppAppearanceBloc, AppAppearanceState>(
                      builder: (context, appearanceState) {
                        return _buildContent(
                          theme: theme,
                          darkModeEnabled: darkModeEnabled,
                          settings: appearanceState.settings,
                        );
                      },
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

  Widget _buildContent({
    required AppTheme theme,
    required bool darkModeEnabled,
    required AppAppearanceSettings settings,
  }) {
    return ListView(
      padding: const EdgeInsets.all(0),
      children: [
        const SizedBox(height: 20),
        
//Appearance Section
        ModernSectionHeader(title: 'APPEARANCE', theme: theme),
        const SizedBox(height: 16),
        _buildDarkModeSwitch(theme, darkModeEnabled),
        const SizedBox(height: 12),
        _buildRoyalModeSwitch(theme, settings),
        
        const SizedBox(height: 32),
        
//Display Section
        ModernSectionHeader(title: 'DISPLAY OPTIONS', theme: theme),
        const SizedBox(height: 16),
        _buildHomeViewDropdown(theme, settings),
        
        const SizedBox(height: 32),
        
//Customization Section
        ModernSectionHeader(title: 'CUSTOMIZATION', theme: theme),
        const SizedBox(height: 16),
        _buildImageUpload(theme, settings),
        
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildDarkModeSwitch(AppTheme theme, bool darkModeEnabled) {
    return ModernSwitchCard(
      title: 'Dark Mode',
      subtitle: 'Switch between light and dark theme',
      icon: Icons.dark_mode_outlined,
      value: darkModeEnabled,
      onChanged: (value) => _handleDarkModeToggle(value, theme),
      theme: theme,
    );
  }

  Widget _buildRoyalModeSwitch(AppTheme theme, AppAppearanceSettings settings) {
    return ModernSwitchCard(
      title: 'Royal Mode',
      subtitle: 'Enable premium features',
      icon: Icons.auto_awesome,
      value: settings.royalModeEnabled,
      onChanged: (value) {
        context.read<AppAppearanceBloc>().add(ToggleRoyalMode(value));
      },
      theme: theme,
    );
  }

  Widget _buildHomeViewDropdown(AppTheme theme, AppAppearanceSettings settings) {
    return ModernDropdownCard(
      title: 'Default Home View',
      subtitle: 'Choose your preferred layout',
      icon: Icons.view_module_outlined,
      value: settings.defaultHomeView,
      options: _homeViewOptions,
      onChanged: (value) {
        if (value != null) {
          context.read<AppAppearanceBloc>().add(ChangeHomeView(value));
        }
      },
      theme: theme,
    );
  }

  Widget _buildImageUpload(AppTheme theme, AppAppearanceSettings settings) {
    return ModernImageUploadCard(
      theme: theme,
      selectedImage: settings.backgroundImage,
      onTap: () => _imageUploadHandler.handleUpload(),
      onRemove: () => _imageUploadHandler.handleRemove(),
    );
  }

  LinearGradient _buildBackgroundGradient(AppTheme theme) {
    return theme.isDark
        ? LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [theme.darkPurple, theme.deepPurple, Colors.black],
          )
        : const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFF5F7FA), Color(0xFFE8EEF5), Color(0xFFD6E4F0)],
          );
  }

  void _handleDarkModeToggle(bool value, AppTheme theme) {
    final newTheme = value ? AppThemes.darkTheme : AppThemes.lightTheme;
    context.read<ThemeBloc>().add(ChangeTheme(newTheme));
    
    final backgroundColor = value ? Colors.grey.shade800 : newTheme.mediumPurple;
    MessageHelper.showDarkModeToggle(context, value, backgroundColor);
  }
}