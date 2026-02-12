import 'package:dartz/dartz.dart';

import '../../../../network/errors/failure.dart';
import '../../data/model/upload_file.dart';

abstract class GetImageUploadRepo{
  Future <Either<Failure,String>>getPresignedCall(UploadFile uploadFile);
}