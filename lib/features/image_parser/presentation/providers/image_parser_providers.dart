import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/ai_parser_datasource.dart';
import '../../data/repositories/image_parser_repository_impl.dart';
import '../../domain/repositories/image_parser_repository.dart';
import '../../domain/usecases/parse_image_usecase.dart';

// 1. DataSource Provider (Data Layer)
final aiParserDataSourceProvider = Provider<AiParserDataSource>((ref) {
  final dataSource = MlKitParserDataSourceImpl();
  ref.onDispose(
    () => dataSource.dispose(),
  ); // Automatically cleans up ML Kit when done
  return dataSource;
});

// 2. Repository Provider (Connects Data Layer to Domain Contract)
final imageParserRepositoryProvider = Provider<ImageParserRepository>((ref) {
  final dataSource = ref.watch(aiParserDataSourceProvider);
  return ImageParserRepositoryImpl(dataSource);
});

// 3. UseCase Provider (Domain Layer)
final parseImageUseCaseProvider = Provider<ParseImageUseCase>((ref) {
  final repository = ref.watch(imageParserRepositoryProvider);
  return ParseImageUseCase(repository);
});
