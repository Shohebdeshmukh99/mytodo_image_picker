import 'dart:io';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;

class ProfileImageController extends GetxController {
  Rx<File?> imageFile = Rx<File?>(null);
  RxString fileName = ''.obs;
  RxDouble fileSizeKB = 0.0.obs;

  final ImagePicker picker = ImagePicker();

  Future<void> pickImage(ImageSource source) async {
    final XFile? picked = await picker.pickImage(source: source, imageQuality: 85);
    if (picked != null) {
      final file = File(picked.path);
      final bytes = await file.length();
      imageFile.value = file;
      fileName.value = p.basename(file.path);
      fileSizeKB.value = bytes / 1024;
    }
  }

  void resetImage() {
    imageFile.value = null;
    fileName.value = '';
    fileSizeKB.value = 0.0;
  }
}
