import 'package:souqplus_customer_app/core/networking/api_result.dart';
import 'package:souqplus_customer_app/features/products/domain/entities/product_details_entity.dart';
import 'package:souqplus_customer_app/features/products/domain/repositories/products_repository.dart';

class GetProductDetailsUseCase {
  final ProductsRepository _repository;
  GetProductDetailsUseCase(this._repository);

  Future<ApiResult<ProductDetailsEntity>> call(String productId) =>
      _repository.getProductDetails(productId);
}
