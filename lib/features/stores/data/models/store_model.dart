import 'package:souqplus_customer_app/features/stores/domain/entities/store_entity.dart';

class StoreModel extends StoreEntity {
  const StoreModel({
    required super.id,
    required super.name,
    required super.ownerName,
    required super.logoUrl,
    required super.categoryId,
    required super.categoryName,
    required super.rating,
    required super.location,
    required super.description,
  });

  factory StoreModel.fromJson(Map<String, dynamic> json) {
    return StoreModel(
      id: json['id']?.toString() ?? '',
      name: json['name'] as String? ?? '',
      ownerName: json['owner_name'] as String? ?? '',
      logoUrl: json['logo_url'] as String? ?? '',
      categoryId: json['category_id']?.toString() ?? '',
      categoryName: json['category_name'] as String? ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      location: json['location'] as String? ?? '',
      description: json['description'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'owner_name': ownerName,
        'logo_url': logoUrl,
        'category_id': categoryId,
        'category_name': categoryName,
        'rating': rating,
        'location': location,
        'description': description,
      };
}
