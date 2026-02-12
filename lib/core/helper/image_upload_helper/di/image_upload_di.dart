import 'package:get_it/get_it.dart';

import '../data/datasource/image_upload_repository_impl.dart';
import '../data/repositories/image_uploaded_repository_imp.dart';
import '../domain/repositories/image_upload_repo.dart';
import '../domain/use_case/upload_image_use_case.dart';
import '../view/bloc/image_uploader_bloc.dart';

Future<void> imageUploadDi(GetIt sl) async {


  sl.registerLazySingleton<ImageUploadRepositoryDataSource>(
        () => UploadImageDataSourceImpl(apiService: sl()),
  );

  sl.registerLazySingleton<GetImageUploadRepo>(
    () =>
        ImageUploadedRepositoryImpl(remoteDataSource: sl(), networkInfo: sl()),
  );

  sl.registerLazySingleton(() => UploadImageUseCase(sl()));

  sl.registerFactory(() => ImageUploadBloc(useCase: sl()));
}
