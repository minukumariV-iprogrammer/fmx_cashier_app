import 'package:dartz/dartz.dart';

import '../../../../network/errors/exceptions.dart';
import '../../../../network/errors/failure.dart';
import '../../../../network/network_info.dart';
import '../../domain/repositories/image_upload_repo.dart';
import '../datasource/image_upload_repository_impl.dart';
import '../model/upload_file.dart';

class ImageUploadedRepositoryImpl implements GetImageUploadRepo {
  final ImageUploadRepositoryDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  ImageUploadedRepositoryImpl
      ({required this.remoteDataSource, required this.networkInfo});


  @override
  Future<Either<Failure, String>> getPresignedCall(UploadFile uploadFile) async {
    if (await networkInfo.isConnected) {
      try {
        final imageData = await remoteDataSource.uploadImage(uploadFile);
        return Right(imageData);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      } on NetworkException catch (_) {
        return const Left(NetworkFailure());
      } catch (e) {
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure(message: 'No Internet connection.'));
    }
  }
}