import 'package:souqplus_customer_app/features/products/domain/entities/product_details_entity.dart';

class ProductDetailsModel extends ProductDetailsEntity {
  const ProductDetailsModel({
    required super.id,
    required super.name,
    required super.imageUrl,
    required super.price,
    super.discountPrice,
    required super.storeId,
    required super.storeName,
    super.description,
    super.availableQuantity,
    required super.galleryImages,
  });

  factory ProductDetailsModel.fromJson(Map<String, dynamic> json) {
    final images = (json['gallery_images'] as List?)?.map((e) => e.toString()).toList() ?? [];
    final mainImg = json['image_url'] as String? ?? '';

    return ProductDetailsModel(
      id: json['id']?.toString() ?? '',
      name: json['name'] as String? ?? '',
      imageUrl: mainImg,
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      discountPrice: (json['discount_price'] as num?)?.toDouble(),
      storeId: json['store_id']?.toString() ?? '',
      storeName: json['store_name'] as String? ?? '',
      description: json['description'] as String? ?? '',
      availableQuantity: json['available_quantity'] as int? ?? 10,
      galleryImages: images.isEmpty ? [mainImg] : images,
    );
  }
}
