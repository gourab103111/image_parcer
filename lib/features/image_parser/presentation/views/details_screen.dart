import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart'; // Or package:flutter/material.dart

class DetailsScreen extends ConsumerWidget {
  final String imagePath;

  const DetailsScreen({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Image Details')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Display the captured image
            Expanded(
              flex: 2,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.file(
                  File(imagePath),
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Center(child: Text('Image preview unavailable')),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Display parsed details
            const Expanded(
              flex: 1,
              child: Card(
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Text('Extracted details will appear here...'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
