import 'package:souqplus_customer_app/core/networking/api_error_handler.dart';
import 'package:souqplus_customer_app/core/networking/api_result.dart';
import 'package:souqplus_customer_app/features/home/domain/entities/product_entity.dart';
import 'package:souqplus_customer_app/features/stores/data/datasources/stores_remote_data_source.dart';
import 'package:souqplus_customer_app/features/stores/domain/entities/store_entity.dart';
import 'package:souqplus_customer_app/features/stores/domain/repositories/stores_repository.dart';

class StoresRepositoryImpl implements StoresRepository {
  final StoresRemoteDataSource _dataSource;
  StoresRepositoryImpl(this._dataSource);

  @override
  Future<ApiResult<List<StoreEntity>>> getStoresByCategory(String categoryId) async {
    try {
      final res = await _dataSource.getStoresByCategory(categoryId);
      return Success(res);
    } catch (e) {
      return Failure(ApiErrorHandler.handle(e));
    }
  }

  @override
  Future<ApiResult<StoreEntity>> getStoreDetails(String storeId) async {
    try {
      final res = await _dataSource.getStoreDetails(storeId);
      return Success(res);
    } catch (e) {
      return Failure(ApiErrorHandler.handle(e));
    }
  }

  @override
  Future<ApiResult<List<ProductEntity>>> getStoreProducts(String storeId) async {
    try {
      final res = await _dataSource.getStoreProducts(storeId);
      return Success(res);
    } catch (e) {
      return Failure(ApiErrorHandler.handle(e));
    }
  }
}
