import 'package:souqplus_customer_app/features/cart/data/datasources/cart_local_data_source.dart';
import 'package:souqplus_customer_app/features/cart/domain/entities/cart_item_entity.dart';
import 'package:souqplus_customer_app/features/cart/domain/repositories/cart_repository.dart';

class CartRepositoryImpl implements CartRepository {
  final CartLocalDataSource _dataSource;
  CartRepositoryImpl(this._dataSource);

  @override
  Future<List<CartItemEntity>> getCartItems() => _dataSource.getCartItems();

  @override
  Future<void> updateQuantity(int itemId, int newQuantity) =>
      _dataSource.updateQuantity(itemId, newQuantity);

  @override
  Future<void> removeItem(int itemId) => _dataSource.removeItem(itemId);

  @override
  Future<void> clearCart() => _dataSource.clearCart();
}
