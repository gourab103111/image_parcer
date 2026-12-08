import 'dart:io';

import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failures.dart';
import '../entities/parsed_document.dart';

abstract class ImageParserRepository {
  Future<Either<Failure, ParsedDocument>> extractDataFromImage(File imageFile);
}
