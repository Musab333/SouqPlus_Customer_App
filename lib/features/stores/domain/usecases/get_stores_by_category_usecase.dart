import 'package:souqplus_customer_app/core/networking/api_result.dart';
import 'package:souqplus_customer_app/features/stores/domain/entities/store_entity.dart';
import 'package:souqplus_customer_app/features/stores/domain/repositories/stores_repository.dart';

class GetStoresByCategoryUseCase {
  final StoresRepository _repository;
  GetStoresByCategoryUseCase(this._repository);

  Future<ApiResult<List<StoreEntity>>> call(String categoryId) =>
      _repository.getStoresByCategory(categoryId);
}
