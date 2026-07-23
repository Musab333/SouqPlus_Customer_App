import 'package:souqplus_customer_app/core/networking/api_error_handler.dart';
import 'package:souqplus_customer_app/core/networking/api_result.dart';
import 'package:souqplus_customer_app/features/products/data/datasources/products_remote_data_source.dart';
import 'package:souqplus_customer_app/features/products/domain/entities/product_details_entity.dart';
import 'package:souqplus_customer_app/features/products/domain/repositories/products_repository.dart';

class ProductsRepositoryImpl implements ProductsRepository {
  final ProductsRemoteDataSource _dataSource;
  ProductsRepositoryImpl(this._dataSource);

  @override
  Future<ApiResult<ProductDetailsEntity>> getProductDetails(String productId) async {
    try {
      final res = await _dataSource.getProductDetails(productId);
      return Success(res);
    } catch (e) {
      return Failure(ApiErrorHandler.handle(e));
    }
  }
}
