class StoreEntity {
  final String id;
  final String name;
  final String ownerName;
  final String logoUrl;
  final String categoryId;
  final String categoryName;
  final double rating;
  final String location;
  final String description;

  const StoreEntity({
    required this.id,
    required this.name,
    required this.ownerName,
    required this.logoUrl,
    required this.categoryId,
    required this.categoryName,
    required this.rating,
    required this.location,
    required this.description,
  });
}
