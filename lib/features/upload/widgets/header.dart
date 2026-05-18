import 'package:flutter/material.dart';
import 'package:upload_images/app/upload_theme.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: UploadTheme.primary,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(
            Icons.cloud_upload_rounded,
            color: Color(0xFF071513),
          ),
        ),
        const SizedBox(width: 14),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Upload App',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
              ),
              SizedBox(height: 3),
              Text(
                'Flutter + XAMPP PHP',
                style: TextStyle(color: UploadTheme.muted, fontSize: 14),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
