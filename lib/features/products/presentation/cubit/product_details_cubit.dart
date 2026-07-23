import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:souqplus_customer_app/core/database/sqliteDB.dart';
import 'package:souqplus_customer_app/core/networking/api_result.dart';
import 'package:souqplus_customer_app/features/products/data/datasources/products_remote_data_source.dart';
import 'package:souqplus_customer_app/features/products/data/repositories/products_repository_impl.dart';
import 'package:souqplus_customer_app/features/products/domain/entities/product_details_entity.dart';
import 'package:souqplus_customer_app/features/products/domain/usecases/get_product_details_usecase.dart';
import 'package:souqplus_customer_app/features/products/presentation/cubit/product_details_state.dart';

class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  ProductDetailsCubit() : super(const ProductDetailsInitial()) {
    final ds = ProductsRemoteDataSourceImpl();
    final repo = ProductsRepositoryImpl(ds);
    _useCase = GetProductDetailsUseCase(repo);
  }

  late final GetProductDetailsUseCase _useCase;
  final SQLiteDatabase _db = SQLiteDatabase();

  Future<void> fetchProductDetails(String productId) async {
    emit(const ProductDetailsLoading());
    final res = await _useCase(productId);

    switch (res) {
      case Success(:final data):
        emit(ProductDetailsSuccess(data));
      case Failure(:final error):
        emit(ProductDetailsError(error.message));
    }
  }

  Future<bool> addToCart(ProductDetailsEntity product, int quantity) async {
    try {
      final existing = await _db.readData(
        "SELECT * FROM cart_items WHERE product_id = '${product.id}'",
      );

      if (existing is List && existing.isNotEmpty) {
        final currentQty = existing.first['quantity'] as int;
        await _db.updateData(
          "UPDATE cart_items SET quantity = ${currentQty + quantity} WHERE product_id = '${product.id}'",
        );
      } else {
        await _db.insert('cart_items', {
          'product_id': product.id,
          'product_name': product.name,
          'product_image': product.imageUrl,
          'price': product.price,
          'discount_price': product.discountPrice,
          'quantity': quantity,
          'store_id': product.storeId,
          'store_name': product.storeName,
          'created_at': DateTime.now().toIso8601String(),
        });
      }
      return true;
    } catch (e) {
      return false;
    }
  }
}
