import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart'; // Or package:flutter/material.dart

class CaptureScreen extends ConsumerWidget {
  const CaptureScreen({super.key});

  Future<void> _openCameraAndNavigate(BuildContext context) async {
    final picker = ImagePicker();

    // 1. Open the device camera
    final XFile? photo = await picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
    );

    if (photo == null || !context.mounted) return;

    // 2. Push to /details with the captured file path
    final String capturedFilePath = photo.path;
    context.push('/details', extra: capturedFilePath);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Capture Image')),
      body: Center(
        child: ElevatedButton.icon(
          icon: const Icon(Icons.camera_alt),
          label: const Text('Capture & View Details'),
          onPressed: () => _openCameraAndNavigate(context),
        ),
      ),
    );
  }
}
