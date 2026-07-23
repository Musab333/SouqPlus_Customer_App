import 'package:souqplus_customer_app/features/cart/domain/entities/cart_item_entity.dart';

class CartItemModel extends CartItemEntity {
  const CartItemModel({
    required super.id,
    required super.productId,
    required super.productName,
    required super.productImage,
    required super.price,
    super.discountPrice,
    required super.quantity,
    required super.storeId,
    required super.storeName,
  });

  factory CartItemModel.fromMap(Map<dynamic, dynamic> map) {
    return CartItemModel(
      id: map['id'] as int? ?? 0,
      productId: map['product_id'] as String? ?? '',
      productName: map['product_name'] as String? ?? '',
      productImage: map['product_image'] as String? ?? '',
      price: (map['price'] as num?)?.toDouble() ?? 0.0,
      discountPrice: (map['discount_price'] as num?)?.toDouble(),
      quantity: map['quantity'] as int? ?? 1,
      storeId: map['store_id'] as String? ?? '',
      storeName: map['store_name'] as String? ?? '',
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'product_id': productId,
        'product_name': productName,
        'product_image': productImage,
        'price': price,
        'discount_price': discountPrice,
        'quantity': quantity,
        'store_id': storeId,
        'store_name': storeName,
      };
}
