import '../repositories/secure_storage_repository.dart';

class DeleteSecureDataUseCase {
  final SecureStorageRepository _repository;

  DeleteSecureDataUseCase(this._repository);

  Future<void> call({required String key}) => _repository.delete(key);
}