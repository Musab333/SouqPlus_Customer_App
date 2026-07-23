import 'package:souqplus_customer_app/features/cart/domain/entities/cart_item_entity.dart';

abstract class CartRepository {
  Future<List<CartItemEntity>> getCartItems();
  Future<void> updateQuantity(int itemId, int newQuantity);
  Future<void> removeItem(int itemId);
  Future<void> clearCart();
}
