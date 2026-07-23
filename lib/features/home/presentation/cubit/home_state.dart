import 'package:souqplus_customer_app/features/home/domain/entities/banner_entity.dart';
import 'package:souqplus_customer_app/features/home/domain/entities/category_entity.dart';
import 'package:souqplus_customer_app/features/home/domain/entities/product_entity.dart';

sealed class HomeState {
  const HomeState();
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeSuccess extends HomeState {
  final List<BannerEntity> banners;
  final List<CategoryEntity> categories;
  final List<ProductEntity> products;

  const HomeSuccess({
    required this.banners,
    required this.categories,
    required this.products,
  });
}

class HomeError extends HomeState {
  final String message;
  const HomeError(this.message);
}
