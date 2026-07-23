import 'package:souqplus_customer_app/features/home/data/mock_data.dart';
import 'package:souqplus_customer_app/features/products/data/models/product_details_model.dart';

abstract class ProductsRemoteDataSource {
  Future<ProductDetailsModel> getProductDetails(String productId);
}

class ProductsRemoteDataSourceImpl implements ProductsRemoteDataSource {
  @override
  Future<ProductDetailsModel> getProductDetails(String productId) async {
    // TODO: confirm exact endpoint path & payload with backend
    // final response = await ApiService.dio.get(ApiConstants.productDetails(productId));
    // return ProductDetailsModel.fromJson(response.data);

    await Future.delayed(const Duration(milliseconds: 500));
    final product = mockProducts.firstWhere(
      (p) => p.id == productId,
      orElse: () => mockProducts.first,
    );

    return ProductDetailsModel(
      id: product.id,
      name: product.name,
      imageUrl: product.imageUrl,
      price: product.price,
      discountPrice: product.discountPrice,
      storeId: product.storeId,
      storeName: product.storeName,
      description: product.description ?? 'منتج فاخر بجودة عالية مصنع بعناية.',
      availableQuantity: product.availableQuantity ?? 10,
      galleryImages: [
        product.imageUrl,
        'https://placehold.co/400x400/E91E63/FFFFFF/png?text=صورة+2',
        'https://placehold.co/400x400/9C27B0/FFFFFF/png?text=صورة+3',
      ],
    );
  }
}
