import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nsmart_dashboard/blocs/settings/app_appearance/app_appearance_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/app_appearance/app_appearance_event.dart';
import 'image_source_picker.dart';
import 'message_helper.dart';

class ImageUploadHandler {
  final BuildContext context;
  final ImagePicker imagePicker;

  ImageUploadHandler({
    required this.context,
    required this.imagePicker,
  });

  Future<void> handleUpload() async {
    try {
      final ImageSource? source = await ImageSourcePicker.show(context);
      if (source == null) return;

      final XFile? pickedFile = await imagePicker.pickImage(
        source: source,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (pickedFile != null) {
        context.read<AppAppearanceBloc>().add(
          UploadBackgroundImage(File(pickedFile.path)),
        );
        MessageHelper.showSuccess(context, 'Image uploaded successfully!');
      }
    } catch (e) {
      MessageHelper.showError(context, 'Failed to pick image: $e');
    }
  }

  void handleRemove() {
    context.read<AppAppearanceBloc>().add(const RemoveBackgroundImage());
    MessageHelper.showSuccess(context, 'Image removed');
  }
}