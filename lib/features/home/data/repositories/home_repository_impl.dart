import 'package:souqplus_customer_app/core/networking/api_error_handler.dart';
import 'package:souqplus_customer_app/core/networking/api_result.dart';
import 'package:souqplus_customer_app/features/home/data/datasources/home_remote_data_source.dart';
import 'package:souqplus_customer_app/features/home/domain/entities/banner_entity.dart';
import 'package:souqplus_customer_app/features/home/domain/entities/category_entity.dart';
import 'package:souqplus_customer_app/features/home/domain/entities/product_entity.dart';
import 'package:souqplus_customer_app/features/home/domain/repositories/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource _dataSource;
  HomeRepositoryImpl(this._dataSource);

  @override
  Future<ApiResult<List<BannerEntity>>> getBanners() async {
    try {
      final result = await _dataSource.getBanners();
      return Success(result);
    } catch (error) {
      return Failure(ApiErrorHandler.handle(error));
    }
  }

  @override
  Future<ApiResult<List<ProductEntity>>> getProducts() async {
    try {
      final result = await _dataSource.getProducts();
      return Success(result);
    } catch (error) {
      return Failure(ApiErrorHandler.handle(error));
    }
  }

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
