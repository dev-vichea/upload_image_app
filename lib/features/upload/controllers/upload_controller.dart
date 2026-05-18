import 'dart:typed_data';

import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:upload_images/app/upload_theme.dart';
import 'package:upload_images/core/config/server_config.dart';
import 'package:upload_images/features/upload/models/uploaded_image.dart';

class UploadController extends GetxController {
  final dio.Dio _dio = dio.Dio(
    dio.BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 20),
      sendTimeout: const Duration(seconds: 30),
    ),
  );
  final ImagePicker _picker = ImagePicker();

  final selectedImage = Rxn<XFile>();
  final selectedBytes = Rxn<Uint8List>();
  final uploadedImages = <UploadedImage>[].obs;
  final isUploading = false.obs;
  final uploadSucceeded = false.obs;
  final uploadProgress = 0.0.obs;
  final status = 'Ready'.obs;
  final serverBase = ServerConfig.defaultServerBase.obs;

  late final TextEditingController serverTextController = TextEditingController(
    text: ServerConfig.defaultServerBase,
  );

  String get uploadUrl =>
      '${serverBase.value.trim().replaceAll(RegExp(r'/+$'), '')}/upload.php';

  Future<void> pickImage(ImageSource source) async {
    final image = await _picker.pickImage(
      source: source,
      imageQuality: 88,
      maxWidth: 1800,
    );

    if (image == null) {
      return;
    }

    selectedImage.value = image;
    selectedBytes.value = await image.readAsBytes();
    uploadSucceeded.value = false;
    uploadProgress.value = 0;
    status.value = image.name;
  }

  Future<void> uploadImage() async {
    final image = selectedImage.value;
    final bytes = selectedBytes.value;

    if (image == null || bytes == null) {
      _toast('Choose an image first');
      return;
    }

    isUploading.value = true;
    uploadSucceeded.value = false;
    uploadProgress.value = 0;
    status.value = 'Uploading';

    try {
      final formData = dio.FormData.fromMap({
        'image': dio.MultipartFile.fromBytes(bytes, filename: image.name),
      });

      final response = await _dio.post<Map<String, dynamic>>(
        uploadUrl,
        data: formData,
        onSendProgress: (sent, total) {
          if (total > 0) {
            uploadProgress.value = sent / total;
          }
        },
      );

      final data = response.data ?? {};
      if (data['success'] == true) {
        final uploaded = UploadedImage.fromJson(data);
        uploadedImages.insert(0, uploaded);
        uploadSucceeded.value = true;
        uploadProgress.value = 1;
        status.value = uploaded.fileName;
        _toast('Upload complete');
      } else {
        throw dio.DioException(
          requestOptions: response.requestOptions,
          message: data['message']?.toString() ?? 'Upload failed',
        );
      }
    } catch (error) {
      uploadSucceeded.value = false;
      status.value = 'Upload failed';
      _toast(error.toString());
    } finally {
      isUploading.value = false;
    }
  }

  void updateServer(String value) {
    final cleanValue = value.trim();
    if (cleanValue.isNotEmpty) {
      serverBase.value = cleanValue;
    }
  }

  void clearSelection() {
    selectedImage.value = null;
    selectedBytes.value = null;
    uploadSucceeded.value = false;
    uploadProgress.value = 0;
    status.value = 'Ready';
  }

  void _toast(String message) {
    Get.snackbar(
      'Local Image Vault',
      message,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      backgroundColor: UploadTheme.text,
      colorText: UploadTheme.surface,
      duration: const Duration(seconds: 3),
    );
  }

  @override
  void onClose() {
    serverTextController.dispose();
    super.onClose();
  }
}
