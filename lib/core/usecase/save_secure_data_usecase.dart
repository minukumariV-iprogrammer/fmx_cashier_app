import '../repositories/secure_storage_repository.dart';

class SaveSecureDataUseCase {
  final SecureStorageRepository _repository;

  SaveSecureDataUseCase(this._repository);

  Future<void> call({required String key, required String value}) => _repository.write(key, value);
}