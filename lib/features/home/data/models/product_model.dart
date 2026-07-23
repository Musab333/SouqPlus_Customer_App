import 'package:souqplus_customer_app/features/home/domain/entities/product_entity.dart';

class ProductModel extends ProductEntity {
  const ProductModel({
    required super.id,
    required super.name,
    required super.imageUrl,
    required super.price,
    super.discountPrice,
    required super.storeId,
    required super.storeName,
    super.description,
    super.availableQuantity,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id']?.toString() ?? '',
      name: json['name'] as String? ?? '',
      imageUrl: json['image_url'] as String? ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      discountPrice: (json['discount_price'] as num?)?.toDouble(),
      storeId: json['store_id']?.toString() ?? '',
      storeName: json['store_name'] as String? ?? '',
      description: json['description'] as String?,
      availableQuantity: json['available_quantity'] as int?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'image_url': imageUrl,
        'price': price,
        'discount_price': discountPrice,
        'store_id': storeId,
        'store_name': storeName,
        'description': description,
        'available_quantity': availableQuantity,
      };
}
