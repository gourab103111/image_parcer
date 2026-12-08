import 'dart:io';

import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

import '../models/parsed_document_model.dart';

/// 1. DataSource Contract
abstract class AiParserDataSource {
  Future<ParsedDocumentModel> parseImage(File imageFile);
}

/// 2. Concrete Implementation (Google ML Kit On-Device OCR)
class MlKitParserDataSourceImpl implements AiParserDataSource {
  final TextRecognizer _textRecognizer;

  MlKitParserDataSourceImpl({TextRecognizer? textRecognizer})
    : _textRecognizer = textRecognizer ?? TextRecognizer();

  @override
  Future<ParsedDocumentModel> parseImage(File imageFile) async {
    try {
      final inputImage = InputImage.fromFile(imageFile);
      final RecognizedText recognizedText = await _textRecognizer.processImage(
        inputImage,
      );

      final rawText = recognizedText.text;

      // Create a short summary from the first line of detected text
      final firstLine = recognizedText.blocks.isNotEmpty
          ? recognizedText.blocks.first.text.split('\n').first
          : 'Scanned Document';

      return ParsedDocumentModel(
        imagePath: imageFile.path,
        rawText: rawText,
        summary: firstLine,
        extractedFields: _extractKeyValuePairs(rawText),
        parsedAt: DateTime.now(),
      );
    } catch (e) {
      throw Exception('ML Kit text recognition failed: $e');
    }
  }

  /// Optional helper to pull simple "Key: Value" lines into structured fields
  Map<String, String> _extractKeyValuePairs(String text) {
    final Map<String, String> fields = {};
    for (final line in text.split('\n')) {
      if (line.contains(':')) {
        final parts = line.split(':');
        if (parts.length >= 2) {
          final key = parts[0].trim();
          final value = parts.sublist(1).join(':').trim();
          if (key.isNotEmpty && value.isNotEmpty) {
            fields[key] = value;
          }
        }
      }
    }
    return fields;
  }

  void dispose() {
    _textRecognizer.close();
  }
}
