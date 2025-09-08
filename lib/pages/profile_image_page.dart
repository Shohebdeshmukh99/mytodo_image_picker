import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../controllers/profile_image_controller.dart';

class ProfileImagePage extends StatelessWidget {
  const ProfileImagePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileImageController());

    return Scaffold(
      appBar: AppBar(title: const Text('Profile Image')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            GestureDetector(
              onTap: () async {
                final ImageSource? source = await showDialog<ImageSource>(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text('Choose image source'),
                    actions: [
                      TextButton.icon(
                        icon: const Icon(Icons.camera_alt),
                        label: const Text('Camera'),
                        onPressed: () => Navigator.pop(context, ImageSource.camera),
                      ),
                      TextButton.icon(
                        icon: const Icon(Icons.photo_library),
                        label: const Text('Gallery'),
                        onPressed: () => Navigator.pop(context, ImageSource.gallery),
                      ),
                    ],
                  ),
                );

                if (source != null) {
                  await controller.pickImage(source);
                }
              },
              child: Obx(() => AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                transitionBuilder: (child, animation) => ScaleTransition(
                  scale: animation,
                  child: FadeTransition(
                    opacity: animation,
                    child: child,
                  ),
                ),
                child: controller.imageFile.value != null
                    ? ClipOval(
                  key: const ValueKey('image'),
                  child: Image.file(
                    controller.imageFile.value!,
                    width: 150,
                    height: 150,
                    fit: BoxFit.cover,
                  ),
                )
                    : Container(
                  key: const ValueKey('placeholder'),
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.grey[300],
                  ),
                  child: const Icon(
                    Icons.add_a_photo,
                    size: 50,
                    color: Colors.grey,
                  ),
                ),
              )),
            ),
            const SizedBox(height: 20),

            // Display file name and size
            Obx(() {
              if (controller.fileName.value.isEmpty) return const SizedBox.shrink();
              return Column(
                children: [
                  Text("File: ${controller.fileName.value}"),
                  Text("Size: ${controller.fileSizeKB.value.toStringAsFixed(2)} KB"),
                ],
              );
            }),

            const Spacer(),

            // Reset button
            Obx(() {
              if (controller.imageFile.value == null) return const SizedBox.shrink();
              return ElevatedButton.icon(
                onPressed: controller.resetImage,
                icon: const Icon(Icons.refresh),
                label: const Text("Reset"),
              );
            }),
          ],
        ),
      ),
    );
  }
}
