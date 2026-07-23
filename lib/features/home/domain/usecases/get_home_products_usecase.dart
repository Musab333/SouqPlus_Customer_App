import 'package:souqplus_customer_app/core/networking/api_result.dart';
import 'package:souqplus_customer_app/features/home/domain/entities/product_entity.dart';
import 'package:souqplus_customer_app/features/home/domain/repositories/home_repository.dart';

class GetHomeProductsUseCase {
  final HomeRepository _repository;
  GetHomeProductsUseCase(this._repository);

  Future<ApiResult<List<ProductEntity>>> call() => _repository.getProducts();
}
