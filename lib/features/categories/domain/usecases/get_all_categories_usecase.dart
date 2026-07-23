import 'package:souqplus_customer_app/core/networking/api_result.dart';
import 'package:souqplus_customer_app/features/categories/domain/repositories/categories_repository.dart';
import 'package:souqplus_customer_app/features/home/domain/entities/category_entity.dart';

class GetAllCategoriesUseCase {
  final CategoriesRepository _repository;
  GetAllCategoriesUseCase(this._repository);

  Future<ApiResult<List<CategoryEntity>>> call() => _repository.getCategories();
}
