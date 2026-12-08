import 'dart:io';

import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/parsed_document.dart';
import '../../domain/repositories/image_parser_repository.dart';
import '../datasources/ai_parser_datasource.dart';

class ImageParserRepositoryImpl implements ImageParserRepository {
  final AiParserDataSource remoteOrLocalDataSource;

  ImageParserRepositoryImpl(this.remoteOrLocalDataSource);

  @override
  Future<Either<Failure, ParsedDocument>> extractDataFromImage(
    File imageFile,
  ) async {
    try {
      // 1. Validate the file exists before calling AI/OCR
      if (!await imageFile.exists()) {
        return const Left(FileFailure('Captured image file not found.'));
      }

      // 2. Call the DataSource (returns a Data Model which extends/converts to ParsedDocument)
      final parsedModel = await remoteOrLocalDataSource.parseImage(imageFile);

      // 3. Return the clean Domain Entity
      return Right(parsedModel.toEntity());
    } on Exception catch (e) {
      return Left(AiParsingFailure('Failed to parse image: $e'));
    }
  }
}
