import 'package:dartz/dartz.dart';

import '../../../../core/network/api_constants.dart';
import '../../../../core/network/errors/failure.dart';
import '../../../deals/domain/entities/fayda_store_entity.dart';
import '../../../deals/domain/repositories/deal_repository.dart';
import '../../domain/entities/store.dart';
import '../entities/category.dart';
import '../entities/sub_category.dart';

class GetStoresUsercase {
  final DealRepository repository;

  GetStoresUsercase(this.repository);

  Future<Either<Failure, List<Store>>> call(
    num pageNumber,
    String? searchValue, String? from,
  ) async {
    final result = await repository.getFaydaStores(
      "all_id",
      pageNumber,
      searchValue,
      from,
    );

    return result.map(
      (faydaStores) =>
          faydaStores
              .map((faydaStore) => _convertFaydaStoreToStore(faydaStore))
              .toList(),
    );
  }

  Store _convertFaydaStoreToStore(FaydaStoreEntity faydaStore) => Store(
    name: faydaStore.storeName,
    storeId: faydaStore.faydaStoreId,
    merchantId: faydaStore.merchantId,
    categories:
        faydaStore.productCategories
            .map(
              (categoryEntity) => Category(
                label: categoryEntity.categoryName,
                icon: ApiConstants.s3BucketPathWithoutSlash + categoryEntity.categoryLogo,
                subCategories:
                    categoryEntity.subcategories
                        .map(
                          (subCategoryEntity) => SubCategory(
                            name: subCategoryEntity.subcategoryName,
                            subCategoryId: subCategoryEntity.id,
                          ),
                        )
                        .toList(),
              ),
            )
            .toList(),
  );
}
