import 'package:souqplus_customer_app/core/networking/api_result.dart';
import 'package:souqplus_customer_app/features/home/domain/entities/category_entity.dart';
import 'package:souqplus_customer_app/features/home/domain/repositories/home_repository.dart';

class GetCategoriesUseCase {
  final HomeRepository _repository;
  GetCategoriesUseCase(this._repository);

  Future<ApiResult<List<CategoryEntity>>> call() => _repository.getCategories();
}
