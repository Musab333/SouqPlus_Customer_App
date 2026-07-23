import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:souqplus_customer_app/core/database/sqliteDB.dart';
import 'package:souqplus_customer_app/features/cart/data/datasources/cart_local_data_source.dart';
import 'package:souqplus_customer_app/features/cart/data/repositories/cart_repository_impl.dart';
import 'package:souqplus_customer_app/features/cart/domain/repositories/cart_repository.dart';
import 'package:souqplus_customer_app/features/cart/presentation/cubit/cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(const CartInitial()) {
    final ds = CartLocalDataSourceImpl(SQLiteDatabase());
    _repository = CartRepositoryImpl(ds);
  }

  late final CartRepository _repository;

  Future<void> fetchCartItems() async {
    emit(const CartLoading());
    try {
      final items = await _repository.getCartItems();
      emit(CartLoaded(items));
    } catch (e) {
      emit(const CartError('فشل تحميل محتويات السلة'));
    }
  }

  Future<void> updateQuantity(int itemId, int quantity) async {
    await _repository.updateQuantity(itemId, quantity);
    await fetchCartItems();
  }

  Future<void> removeItem(int itemId) async {
    await _repository.removeItem(itemId);
    await fetchCartItems();
  }

  Future<void> clearCart() async {
    await _repository.clearCart();
    await fetchCartItems();
  }
}
