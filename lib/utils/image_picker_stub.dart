import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';

/// Native (Android / iOS / Desktop) image picker implementation using image_picker plugin
Future<String?> pickImageFromDevice() async {
  try {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1024,
      maxHeight: 1024,
      imageQuality: 80,
    );

    if (image != null) {
      final bytes = await image.readAsBytes();
      final base64Str = base64Encode(bytes);
      final mime = image.mimeType ?? 'image/jpeg';
      return 'data:$mime;base64,$base64Str';
    }
  } catch (e) {
    debugPrint('Error picking image from device gallery: $e');
  }
  return null;
}
