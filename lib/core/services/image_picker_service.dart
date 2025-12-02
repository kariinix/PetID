import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';

class ImagePickerService {
  ImagePickerService({
    ImagePicker? picker,
  }) : _picker = picker ?? ImagePicker();

  final ImagePicker _picker;

  Future<XFile?> pickFromGallery({int imageQuality = 90}) async {
    try {
      final file = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: imageQuality,
      );
      return file;
    } catch (e) {
      debugPrint('ImagePickerService.pickFromGallery error: $e');
      return null;
    }
  }

  Future<XFile?> pickFromCamera({int imageQuality = 90}) async {
    try {
      final file = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: imageQuality,
      );
      return file;
    } catch (e) {
      debugPrint('ImagePickerService.pickFromCamera error: $e');
      return null;
    }
  }

  Future<List<XFile>> pickMultiImage({int imageQuality = 90}) async {
    try {
      final files = await _picker.pickMultiImage(
        imageQuality: imageQuality,
      );
      return files;
    } catch (e) {
      debugPrint('ImagePickerService.pickMultiImage error: $e');
      return [];
    }
  }
}
