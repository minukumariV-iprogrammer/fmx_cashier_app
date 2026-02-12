import '../repositories/secure_storage_repository.dart';

class ReadSecureDataUseCase {
  final SecureStorageRepository _repository;

  ReadSecureDataUseCase(this._repository);

  Future<String?> call({required String key}) => _repository.read(key);
}