import 'package:dartz/dartz.dart';

import '../../../../network/errors/failure.dart';
import '../../data/model/upload_file.dart';
import '../repositories/image_upload_repo.dart';

class UploadImageUseCase {
  final GetImageUploadRepo repository;

  UploadImageUseCase(this.repository);

  Future<Either<Failure, String>> uploadImage({required UploadFile uploadFile,})=> repository.getPresignedCall(uploadFile);
}
