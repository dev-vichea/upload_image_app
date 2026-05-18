import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:upload_images/app/upload_theme.dart';
import 'package:upload_images/features/upload/pages/upload_page.dart';

class UploadApp extends StatelessWidget {
  const UploadApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Local Image Vault',
      theme: UploadTheme.light,
      home: const UploadPage(),
    );
  }
}
