import 'package:souqplus_customer_app/core/database/sqliteDB.dart';
import 'package:souqplus_customer_app/features/cart/data/models/cart_item_model.dart';

abstract class CartLocalDataSource {
  Future<List<CartItemModel>> getCartItems();
  Future<void> updateQuantity(int itemId, int newQuantity);
  Future<void> removeItem(int itemId);
  Future<void> clearCart();
}

class CartLocalDataSourceImpl implements CartLocalDataSource {
  final SQLiteDatabase _db;
  CartLocalDataSourceImpl(this._db);

  @override
  Future<List<CartItemModel>> getCartItems() async {
    final list = await _db.read('cart_items');
    if (list is List) {
      return list.map((e) => CartItemModel.fromMap(e)).toList();
    }
    return [];
  }

  @override
  Future<void> updateQuantity(int itemId, int newQuantity) async {
    if (newQuantity <= 0) {
      await removeItem(itemId);
    } else {
      await _db.updateData(
        "UPDATE cart_items SET quantity = $newQuantity WHERE id = $itemId",
      );
    }
  }

  @override
  Future<void> removeItem(int itemId) async {
    await _db.deleteData("DELETE FROM cart_items WHERE id = $itemId");
  }

  @override
  Future<void> clearCart() async {
    await _db.deleteData("DELETE FROM cart_items");
  }
}
