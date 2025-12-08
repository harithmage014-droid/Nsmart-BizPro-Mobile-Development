import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_bloc.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_state.dart';

class ImageSourcePicker {
  static Future<ImageSource?> show(BuildContext context) {
    return showModalBottomSheet<ImageSource>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return BlocBuilder<ThemeBloc, ThemeState>(
          builder: (context, state) {
            final theme = state.currentTheme;
            return Container(
              decoration: BoxDecoration(
                color: theme.isDark ? theme.darkPurple : Colors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: SafeArea(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 12),
                    Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: theme.isDark ? Colors.white.withOpacity(0.3) : Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Choose Image Source',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: theme.primaryText,
                      ),
                    ),
                    const SizedBox(height: 20),
                    ListTile(
                      leading: Icon(
                        Icons.camera_alt,
                        color: theme.isDark ? Colors.white : theme.mediumPurple,
                      ),
                      title: Text(
                        'Camera',
                        style: TextStyle(color: theme.primaryText, fontSize: 16),
                      ),
                      onTap: () => Navigator.pop(context, ImageSource.camera),
                    ),
                    ListTile(
                      leading: Icon(
                        Icons.photo_library,
                        color: theme.isDark ? Colors.white : theme.mediumPurple,
                      ),
                      title: Text(
                        'Gallery',
                        style: TextStyle(color: theme.primaryText, fontSize: 16),
                      ),
                      onTap: () => Navigator.pop(context, ImageSource.gallery),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}