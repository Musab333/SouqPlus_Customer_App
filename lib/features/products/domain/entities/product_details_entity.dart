import 'package:souqplus_customer_app/features/home/domain/entities/product_entity.dart';

class ProductDetailsEntity extends ProductEntity {
  final List<String> galleryImages;

  const ProductDetailsEntity({
    required super.id,
    required super.name,
    required super.imageUrl,
    required super.price,
    super.discountPrice,
    required super.storeId,
    required super.storeName,
    super.description,
    super.availableQuantity,
    required this.galleryImages,
  });
}
