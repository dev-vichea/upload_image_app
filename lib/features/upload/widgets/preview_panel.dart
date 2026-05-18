import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:upload_images/app/upload_theme.dart';
import 'package:upload_images/features/upload/controllers/upload_controller.dart';

class PreviewPanel extends StatelessWidget {
  const PreviewPanel({super.key, required this.controller});

  final UploadController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final bytes = controller.selectedBytes.value;

      return Container(
        height: 460,
        decoration: BoxDecoration(
          color: UploadTheme.surface,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: UploadTheme.border),
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            Positioned.fill(
              child: bytes == null
                  ? const _EmptyPreview()
                  : Image.memory(bytes, fit: BoxFit.cover),
            ),
            Positioned(
              left: 14,
              right: 14,
              bottom: 14,
              child: _UploadProgress(controller: controller),
            ),
          ],
        ),
      );
    });
  }
}

class _EmptyPreview extends StatelessWidget {
  const _EmptyPreview();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF151A21),
      child: const Center(
        child: Icon(
          Icons.add_photo_alternate_outlined,
          size: 84,
          color: Color(0xFF4A5565),
        ),
      ),
    );
  }
}

class _UploadProgress extends StatelessWidget {
  const _UploadProgress({required this.controller});

  final UploadController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final progress = controller.uploadProgress.value;
      final percent = (progress * 100).clamp(0, 100).round();

      return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xE611151B),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: UploadTheme.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    controller.status.value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                Text(
                  '$percent%',
                  style: const TextStyle(color: UploadTheme.primary),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                minHeight: 8,
                value: progress,
                backgroundColor: const Color(0xFF293241),
                color: UploadTheme.primary,
              ),
            ),
          ],
        ),
      );
    });
  }
}
