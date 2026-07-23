import 'package:souqplus_customer_app/core/networking/api_result.dart';
import 'package:souqplus_customer_app/features/stores/domain/entities/store_entity.dart';
import 'package:souqplus_customer_app/features/stores/domain/repositories/stores_repository.dart';

class GetStoreDetailsUseCase {
  final StoresRepository _repository;
  GetStoreDetailsUseCase(this._repository);

  Future<ApiResult<StoreEntity>> call(String storeId) =>
      _repository.getStoreDetails(storeId);
}
