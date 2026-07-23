import 'package:souqplus_customer_app/core/networking/api_result.dart';
import 'package:souqplus_customer_app/features/home/domain/entities/product_entity.dart';
import 'package:souqplus_customer_app/features/stores/domain/repositories/stores_repository.dart';

class GetStoreProductsUseCase {
  final StoresRepository _repository;
  GetStoreProductsUseCase(this._repository);

  Future<ApiResult<List<ProductEntity>>> call(String storeId) =>
      _repository.getStoreProducts(storeId);
}
