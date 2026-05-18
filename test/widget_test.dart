import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upload_images/app/upload_app.dart';

void main() {
  testWidgets('shows upload controls', (WidgetTester tester) async {
    await tester.pumpWidget(const UploadApp());

    expect(find.text('Upload ID'), findsWidgets);
    expect(find.text('Tap to upload photo'), findsOneWidget);
    expect(find.text('Open camera'), findsOneWidget);
    expect(find.byIcon(Icons.cloud_upload_outlined), findsOneWidget);
  });
}
