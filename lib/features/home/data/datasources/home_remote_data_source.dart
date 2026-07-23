import 'package:souqplus_customer_app/features/home/data/models/banner_model.dart';
import 'package:souqplus_customer_app/features/home/data/models/category_model.dart';
import 'package:souqplus_customer_app/features/home/data/models/product_model.dart';
import 'package:souqplus_customer_app/features/home/data/mock_data.dart';

/// Home remote data source — currently returns mock data.
abstract class HomeRemoteDataSource {
  Future<List<BannerModel>> getBanners();
  Future<List<ProductModel>> getProducts();
  Future<List<CategoryModel>> getCategories();
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  @override
  Future<List<BannerModel>> getBanners() async {
    // TODO: confirm exact endpoint path & payload with backend
    // final response = await ApiService.dio.get(ApiConstants.banners);
    // return (response.data as List).map((e) => BannerModel.fromJson(e)).toList();

    await Future.delayed(const Duration(milliseconds: 500));
    return mockBanners;
  }

  @override
  Future<List<ProductModel>> getProducts() async {
    // TODO: confirm exact endpoint path & payload with backend
    // final response = await ApiService.dio.get(ApiConstants.products);
    // return (response.data as List).map((e) => ProductModel.fromJson(e)).toList();

    await Future.delayed(const Duration(milliseconds: 600));
    return mockProducts;
  }

  @override
  Future<List<CategoryModel>> getCategories() async {
    // TODO: confirm exact endpoint path & payload with backend
    // final response = await ApiService.dio.get(ApiConstants.categories);
    // return (response.data as List).map((e) => CategoryModel.fromJson(e)).toList();

    await Future.delayed(const Duration(milliseconds: 400));
    return mockCategories;
  }
}
