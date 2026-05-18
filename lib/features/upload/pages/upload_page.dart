import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:upload_images/app/upload_theme.dart';
import 'package:upload_images/features/upload/controllers/upload_controller.dart';

class UploadPage extends StatelessWidget {
  const UploadPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(UploadController());

    return Scaffold(
      backgroundColor: UploadTheme.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // const SizedBox(height: 46),
                              const _TitleBlock(),
                              const SizedBox(height: 40),
                              UploadDropZone(controller: controller),
                              _ClearUploadButton(controller: controller),
                              const SizedBox(height: 18),
                              _EndpointField(controller: controller),
                              const SizedBox(height: 24),
                            ],
                          ),
                        ),
                      ),
                      _PrimaryUploadButton(controller: controller),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _TitleBlock extends StatelessWidget {
  const _TitleBlock();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Upload Image',
          style: TextStyle(
            color: UploadTheme.text,
            fontSize: 32,
            fontWeight: FontWeight.w800,
            letterSpacing: 0,
          ),
        ),
        SizedBox(height: 10),
        Text(
          'Upload a photo from gallery or take a photo',
          style: TextStyle(
            color: UploadTheme.text,
            fontSize: 17,
            height: 1.35,
            letterSpacing: 0,
          ),
        ),
      ],
    );
  }
}

class UploadDropZone extends StatelessWidget {
  const UploadDropZone({super.key, required this.controller});

  final UploadController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final bytes = controller.selectedBytes.value;

      return Stack(
        children: [
          // Background Image (Clean, no opacity)
          if (bytes != null)
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Image.memory(bytes, fit: BoxFit.cover),
              ),
            ),

          // Main Content (Dashed border and state-specific UI)
          CustomPaint(
            painter: _DashedBorderPainter(
              color: UploadTheme.border,
              radius: 18,
            ),
            child: Container(
              constraints: const BoxConstraints(minHeight: 330),
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 34),
              child: Center(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  child: _content(),
                ),
              ),
            ),
          ),
        ],
      );
    });
  }

  Widget _content() {
    if (controller.isUploading.value) {
      return _UploadingState(controller: controller);
    }

    if (controller.uploadSucceeded.value) {
      return _SuccessState(controller: controller);
    }

    if (controller.selectedImage.value != null) {
      return _ReadyState(controller: controller);
    }

    return _IdleState(controller: controller);
  }
}

class _IdleState extends StatelessWidget {
  const _IdleState({required this.controller});

  final UploadController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      key: const ValueKey('idle'),
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const _CircleIcon(icon: Icons.cloud_upload_outlined),
        const SizedBox(height: 22),
        TextButton(
          onPressed: () => controller.pickImage(ImageSource.gallery),
          style: TextButton.styleFrom(
            foregroundColor: UploadTheme.primary,
            textStyle: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          child: const Text('Tap to upload photo'),
        ),
        const SizedBox(height: 5),
        const _OrDivider(),
        const SizedBox(height: 26),
        FilledButton(
          onPressed: () => controller.pickImage(ImageSource.camera),
          style: FilledButton.styleFrom(
            backgroundColor: UploadTheme.primary,
            foregroundColor: Colors.white,
            minimumSize: const Size(160, 52),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: const Text(
            'Open camera',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
  }
}

class _ReadyState extends StatelessWidget {
  const _ReadyState({required this.controller});

  final UploadController controller;

  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink(key: ValueKey('ready'));
  }
}

class _UploadingState extends StatelessWidget {
  const _UploadingState({required this.controller});

  final UploadController controller;

  @override
  Widget build(BuildContext context) {
    final progress = controller.uploadProgress.value;
    final percent = (progress * 100).clamp(0, 100).round();

    return Column(
      key: const ValueKey('uploading'),
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '$percent%',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 32,
            fontWeight: FontWeight.w900,
            shadows: [Shadow(color: Colors.black45, blurRadius: 12)],
          ),
        ),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              minHeight: 10,
              value: progress,
              backgroundColor: Colors.white.withOpacity(0.3),
              color: UploadTheme.primary,
            ),
          ),
        ),
      ],
    );
  }
}

class _SuccessState extends StatelessWidget {
  const _SuccessState({required this.controller});

  final UploadController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      key: const ValueKey('success'),
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 74,
          height: 74,
          decoration: BoxDecoration(
            color: const Color(0xFFE3F5EA),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: UploadTheme.success.withOpacity(0.2),
                blurRadius: 15,
                spreadRadius: 2,
              ),
            ],
          ),
          child: const Center(
            child: CircleAvatar(
              radius: 22,
              backgroundColor: UploadTheme.success,
              child: Icon(Icons.check_rounded, color: Colors.white, size: 30),
            ),
          ),
        ),
      ],
    );
  }
}

class _PrimaryUploadButton extends StatelessWidget {
  const _PrimaryUploadButton({required this.controller});

  final UploadController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final canUpload =
          controller.selectedImage.value != null &&
          !controller.isUploading.value &&
          !controller.uploadSucceeded.value;

      return FilledButton(
        onPressed: canUpload ? controller.uploadImage : null,
        style: FilledButton.styleFrom(
          backgroundColor: UploadTheme.primary,
          disabledBackgroundColor: UploadTheme.primarySoft,
          foregroundColor: Colors.white,
          disabledForegroundColor: Colors.white,
          minimumSize: const Size.fromHeight(64),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Text(
          controller.isUploading.value ? 'Uploading...' : 'Upload',
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
        ),
      );
    });
  }
}

class _EndpointField extends StatelessWidget {
  const _EndpointField({required this.controller});

  final UploadController controller;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller.serverTextController,
      onChanged: controller.updateServer,
      keyboardType: TextInputType.url,
      textInputAction: TextInputAction.done,
      style: const TextStyle(color: UploadTheme.text, fontSize: 13),
      decoration: InputDecoration(
        prefixIcon: const Icon(
          Icons.link_rounded,
          color: UploadTheme.muted,
          size: 18,
        ),
        labelText: 'Local server endpoint',
        labelStyle: const TextStyle(color: UploadTheme.muted),
        filled: true,
        fillColor: UploadTheme.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: UploadTheme.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: UploadTheme.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: UploadTheme.primary),
        ),
      ),
    );
  }
}

class _ClearUploadButton extends StatelessWidget {
  const _ClearUploadButton({required this.controller});

  final UploadController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isSelected = controller.selectedImage.value != null;
      if (!isSelected) return const SizedBox.shrink();

      return Padding(
        padding: const EdgeInsets.only(top: 12),
        child: Center(
          child: TextButton.icon(
            onPressed: controller.clearSelection,
            icon: const Icon(Icons.delete_outline_rounded),
            label: const Text('Clear Upload'),
            style: TextButton.styleFrom(
              foregroundColor: UploadTheme.text,
              textStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      );
    });
  }
}

class _CircleIcon extends StatelessWidget {
  const _CircleIcon({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70,
      height: 70,
      decoration: const BoxDecoration(
        color: UploadTheme.surfaceHigh,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: const Color(0xFF555B66), size: 34),
    );
  }
}


class _OrDivider extends StatelessWidget {
  const _OrDivider();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(child: Divider(color: Color(0xFFE7E9EE), height: 1)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 14),
          child: Text(
            'OR',
            style: TextStyle(color: UploadTheme.text, fontSize: 13),
          ),
        ),
        Expanded(child: Divider(color: Color(0xFFE7E9EE), height: 1)),
      ],
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  const _DashedBorderPainter({required this.color, required this.radius});

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.4
      ..style = PaintingStyle.stroke;

    final rect = Offset.zero & size;
    final path = Path()
      ..addRRect(RRect.fromRectAndRadius(rect, Radius.circular(radius)));

    for (final metric in path.computeMetrics()) {
      var distance = 0.0;
      const dashWidth = 6.0;
      const dashSpace = 7.0;
      while (distance < metric.length) {
        canvas.drawPath(
          metric.extractPath(distance, distance + dashWidth),
          paint,
        );
        distance += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.radius != radius;
  }
}

