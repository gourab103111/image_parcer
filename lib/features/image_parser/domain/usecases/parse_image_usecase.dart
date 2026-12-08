import 'dart:io';

import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failures.dart';
import '../entities/parsed_document.dart';
import '../repositories/image_parser_repository.dart';

class ParseImageUseCase {
  final ImageParserRepository repository;
  ParseImageUseCase(this.repository);

  Future<Either<Failure, ParsedDocument>> call(File imageFile) {
    return repository.extractDataFromImage(imageFile);
  }
}
