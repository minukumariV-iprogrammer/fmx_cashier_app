import 'package:dartz/dartz.dart';

import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/network/errors/failure.dart';
import '../../../../core/usecase/read_secure_data_usecase.dart';
import '../../data/models/sp_list_model.dart';
import '../repositories/service_provider_repository.dart' show ServiceProviderRepository;

class GetServiceProviderList {
  final ServiceProviderRepository repository;

  GetServiceProviderList(this.repository);

  Future<Either<Failure,ServiceProviderListData>> call(String fromWho,num pageNumber,String categoryId,String? searchValue) async {
    final readData = sl<ReadSecureDataUseCase>();
    final userId = await readData(key: SharedPreferenceKeys.userId);
    return await repository.getServiceProviderList(userId ?? "",fromWho,pageNumber,categoryId,searchValue);
  }
}
