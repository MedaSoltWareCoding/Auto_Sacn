import '../../domain/repositories/ai_repository.dart';
import '../datasources/ai_data_source.dart';

class AiRepositoryImpl implements AiRepository {
  final AiDataSource dataSource;

  AiRepositoryImpl({required this.dataSource});

  @override
  Future<String> getDiagnosticAdvice(String query) {
    return dataSource.askAi(query);
  }
}
