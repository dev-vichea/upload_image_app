import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:upload_images/app/upload_theme.dart';
import 'package:upload_images/features/upload/controllers/upload_controller.dart';
import 'package:upload_images/features/upload/widgets/metric_tile.dart';
import 'package:upload_images/features/upload/widgets/tool_button.dart';

class ActionPanel extends StatelessWidget {
  const ActionPanel({super.key, required this.controller});

  final UploadController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: UploadTheme.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: UploadTheme.border),
      ),
      child: Obx(
        () => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MetricTile(
              icon: Icons.storage_rounded,
              label: 'Server',
              value: controller.uploadUrl.replaceAll('/upload.php', ''),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controller.serverTextController,
              onChanged: controller.updateServer,
              keyboardType: TextInputType.url,
              textInputAction: TextInputAction.done,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.link_rounded),
                labelText: 'Endpoint',
                filled: true,
                fillColor: UploadTheme.surfaceHigh,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: UploadTheme.primary),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ToolButton(
                    icon: Icons.photo_library_rounded,
                    label: 'Gallery',
                    onTap: controller.isUploading.value
                        ? null
                        : () => controller.pickImage(ImageSource.gallery),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ToolButton(
                    icon: Icons.photo_camera_rounded,
                    label: 'Camera',
                    onTap: controller.isUploading.value
                        ? null
                        : () => controller.pickImage(ImageSource.camera),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: controller.isUploading.value
                  ? null
                  : controller.uploadImage,
              icon: controller.isUploading.value
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.upload_rounded),
              label: const Text('Upload'),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: controller.isUploading.value
                  ? null
                  : controller.clearSelection,
              icon: const Icon(Icons.close_rounded),
              label: const Text('Clear'),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
