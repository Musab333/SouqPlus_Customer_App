import 'package:souqplus_customer_app/features/home/data/mock_data.dart';
import 'package:souqplus_customer_app/features/home/data/models/product_model.dart';
import 'package:souqplus_customer_app/features/stores/data/mock_data.dart';
import 'package:souqplus_customer_app/features/stores/data/models/store_model.dart';

abstract class StoresRemoteDataSource {
  Future<List<StoreModel>> getStoresByCategory(String categoryId);
  Future<StoreModel> getStoreDetails(String storeId);
  Future<List<ProductModel>> getStoreProducts(String storeId);
}

class StoresRemoteDataSourceImpl implements StoresRemoteDataSource {
  @override
  Future<List<StoreModel>> getStoresByCategory(String categoryId) async {
    // TODO: confirm exact endpoint path & payload with backend
    // final response = await ApiService.dio.get(ApiConstants.storesByCategory(categoryId));
    // return (response.data as List).map((e) => StoreModel.fromJson(e)).toList();

    await Future.delayed(const Duration(milliseconds: 500));
    final filtered = mockStores.where((s) => s.categoryId == categoryId).toList();
    return filtered.isEmpty ? mockStores : filtered;
  }

  @override
  Future<StoreModel> getStoreDetails(String storeId) async {
    // TODO: confirm exact endpoint path & payload with backend
    // final response = await ApiService.dio.get(ApiConstants.storeDetails(storeId));
    // return StoreModel.fromJson(response.data);

    await Future.delayed(const Duration(milliseconds: 400));
    return mockStores.firstWhere(
      (s) => s.id == storeId,
      orElse: () => mockStores.first,
    );
  }

  @override
  Future<List<ProductModel>> getStoreProducts(String storeId) async {
    // TODO: confirm exact endpoint path & payload with backend
    // final response = await ApiService.dio.get(ApiConstants.storeProducts(storeId));
    // return (response.data as List).map((e) => ProductModel.fromJson(e)).toList();

    await Future.delayed(const Duration(milliseconds: 500));
    final filtered = mockProducts.where((p) => p.storeId == storeId).toList();
    return filtered.isEmpty ? mockProducts : filtered;
  }
}
