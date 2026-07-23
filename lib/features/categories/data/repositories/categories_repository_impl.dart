import 'package:souqplus_customer_app/core/networking/api_error_handler.dart';
import 'package:souqplus_customer_app/core/networking/api_result.dart';
import 'package:souqplus_customer_app/features/categories/domain/repositories/categories_repository.dart';
import 'package:souqplus_customer_app/features/home/data/datasources/home_remote_data_source.dart';
import 'package:souqplus_customer_app/features/home/domain/entities/category_entity.dart';

class CategoriesRepositoryImpl implements CategoriesRepository {
  final HomeRemoteDataSource _dataSource;
  CategoriesRepositoryImpl(this._dataSource);

  @override
  Future<ApiResult<List<CategoryEntity>>> getCategories() async {
    try {
      final result = await _dataSource.getCategories();
      return Success(result);
    } catch (error) {
      return Failure(ApiErrorHandler.handle(error));
    }
  }
}
