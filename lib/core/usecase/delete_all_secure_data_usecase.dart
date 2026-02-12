import '../repositories/secure_storage_repository.dart';

class DeleteAllSecureDataUseCase {
  final SecureStorageRepository _repository;

  DeleteAllSecureDataUseCase(this._repository);

  Future<void> call() => _repository.deleteAll();
}