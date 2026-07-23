import 'package:souqplus_customer_app/core/networking/api_result.dart';
import 'package:souqplus_customer_app/features/products/domain/entities/product_details_entity.dart';

abstract class ProductsRepository {
  Future<ApiResult<ProductDetailsEntity>> getProductDetails(String productId);
}
