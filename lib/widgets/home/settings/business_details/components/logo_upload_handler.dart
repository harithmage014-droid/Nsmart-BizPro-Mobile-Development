import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nsmart_dashboard/blocs/settings/business_details/business_details_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/business_details/business_details_event.dart';
import 'package:nsmart_dashboard/widgets/home/settings/app_appearance/components/image_source_picker.dart';
import 'package:nsmart_dashboard/widgets/home/settings/app_appearance/components/message_helper.dart';
import 'dart:io';

/// Helper class to handle logo upload and delete operations
class LogoUploadHandler {
  static final ImagePicker _imagePicker = ImagePicker();

  /// Handle logo upload from camera or gallery
  static Future<void> handleUpload(BuildContext context) async {
    try {
      final ImageSource? source = await ImageSourcePicker.show(context);
      if (source == null) return;

      final XFile? pickedFile = await _imagePicker.pickImage(
        source: source,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 90,
      );

      if (pickedFile != null) {
        if (context.mounted) {
          context.read<BusinessDetailsBloc>().add(
                UploadBusinessLogo(File(pickedFile.path)),
              );
          MessageHelper.showSuccess(context, 'Logo uploaded successfully!');
        }
      }
    } catch (e) {
      if (context.mounted) {
        MessageHelper.showError(context, 'Failed to upload logo: $e');
      }
    }
  }

  /// Handle logo deletion with confirmation
  static void handleDelete(BuildContext context) {
    final hasLogo = context.read<BusinessDetailsBloc>().state.data.hasLogo;

    if (!hasLogo) {
      MessageHelper.showError(context, 'No logo to delete');
      return;
    }

    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text(
            'Delete Logo',
            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          content: const Text(
            'Are you sure you want to delete your business logo?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(
                'Cancel',
                style: TextStyle(
                  color: Colors.grey.shade700,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                context
                    .read<BusinessDetailsBloc>()
                    .add(const DeleteBusinessLogo());
                Navigator.pop(dialogContext);
                MessageHelper.showSuccess(context, 'Logo deleted');
              },
              child: const Text(
                'Delete',
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}