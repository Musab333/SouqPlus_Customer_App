import 'package:souqplus_customer_app/core/networking/api_result.dart';
import 'package:souqplus_customer_app/features/home/domain/entities/product_entity.dart';
import 'package:souqplus_customer_app/features/stores/domain/entities/store_entity.dart';

abstract class StoresRepository {
  Future<ApiResult<List<StoreEntity>>> getStoresByCategory(String categoryId);
  Future<ApiResult<StoreEntity>> getStoreDetails(String storeId);
  Future<ApiResult<List<ProductEntity>>> getStoreProducts(String storeId);
}
