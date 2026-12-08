import '../../domain/entities/parsed_document.dart';

class ParsedDocumentModel extends ParsedDocument {
  const ParsedDocumentModel({
    required super.imagePath,
    required super.rawText,
    required super.summary,
    super.extractedFields,
    required super.parsedAt,
  });

  /// Converts Data Model -> Pure Domain Entity
  ParsedDocument toEntity() {
    return ParsedDocument(
      imagePath: imagePath,
      rawText: rawText,
      summary: summary,
      extractedFields: extractedFields,
      parsedAt: parsedAt,
    );
  }
}
