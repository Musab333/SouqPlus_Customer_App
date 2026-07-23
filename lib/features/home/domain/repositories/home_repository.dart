import 'package:souqplus_customer_app/core/networking/api_result.dart';
import 'package:souqplus_customer_app/features/home/domain/entities/banner_entity.dart';
import 'package:souqplus_customer_app/features/home/domain/entities/category_entity.dart';
import 'package:souqplus_customer_app/features/home/domain/entities/product_entity.dart';

abstract class HomeRepository {
  Future<ApiResult<List<BannerEntity>>> getBanners();
  Future<ApiResult<List<ProductEntity>>> getProducts();
  Future<ApiResult<List<CategoryEntity>>> getCategories();
}
