import 'dart:async';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/parsed_document.dart';

import '../providers/image_parser_providers.dart';

class ImageParserViewModel extends AsyncNotifier<ParsedDocument?> {
  @override
  FutureOr<ParsedDocument?> build() => null; // Initial empty state

  Future<void> scanAndParse(File imageFile) async {
    state = const AsyncLoading(); // Updates View to show spinner

    final parseUseCase = ref.read(parseImageUseCaseProvider);
    final result = await parseUseCase(imageFile);

    state = result.fold(
      (failure) => AsyncError(failure.message, StackTrace.current),
      (parsedDoc) => AsyncData(parsedDoc),
    );
  }
}
