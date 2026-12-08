class ParsedDocument {
  final String imagePath;
  final String rawText;
  final String summary;
  final Map<String, String> extractedFields;
  final DateTime parsedAt;

  const ParsedDocument({
    required this.imagePath,
    required this.rawText,
    required this.summary,
    this.extractedFields = const {},
    required this.parsedAt,
  });

  // Helper to check if the AI found anything useful
  bool get hasContent =>
      rawText.trim().isNotEmpty || extractedFields.isNotEmpty;
}
