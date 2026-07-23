class ProductEntity {
  final String id;
  final String name;
  final String imageUrl;
  final double price;
  final double? discountPrice;
  final String storeId;
  final String storeName;
  final String? description;
  final int? availableQuantity;

  const ProductEntity({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.price,
    this.discountPrice,
    required this.storeId,
    required this.storeName,
    this.description,
    this.availableQuantity,
  });
}
