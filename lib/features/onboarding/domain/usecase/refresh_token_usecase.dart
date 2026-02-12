import 'package:dartz/dartz.dart';

import '../../../../core/network/api_constants.dart';
import '../../../../core/network/errors/failure.dart';
import '../../data/models/refresh_token_request_model.dart';
import '../../data/models/refresh_token_response_model.dart';
import '../repositories/auth_repository.dart';


class RefreshTokenUseCase {
  final AuthRepository _repository;

  RefreshTokenUseCase(this._repository);

  @override
  Future<Either<Failure, RefreshTokenResponseModel>> call(String refreshToken) async {
    final requestModel = RefreshTokenRequestModel(portal: ApiConstants.customer,refreshToken: refreshToken);
    return await _repository.refreshToken(requestModel);
  }
}