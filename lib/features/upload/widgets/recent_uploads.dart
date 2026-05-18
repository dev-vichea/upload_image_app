import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:upload_images/app/upload_theme.dart';
import 'package:upload_images/features/upload/controllers/upload_controller.dart';

class RecentUploads extends StatelessWidget {
  const RecentUploads({super.key, required this.controller});

  final UploadController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.uploadedImages.isEmpty) {
        return const SizedBox.shrink();
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Recent uploads',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          ...controller.uploadedImages.map(
            (image) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: UploadTheme.surface,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: UploadTheme.border),
              ),
              child: Row(
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: UploadTheme.surfaceHigh,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.image_rounded,
                      color: UploadTheme.primary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          image.fileName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          image.readableSize,
                          style: const TextStyle(
                            color: UploadTheme.muted,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    });
  }
}
