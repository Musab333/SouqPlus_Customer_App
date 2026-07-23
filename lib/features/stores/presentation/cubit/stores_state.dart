import 'package:souqplus_customer_app/features/home/domain/entities/product_entity.dart';
import 'package:souqplus_customer_app/features/stores/domain/entities/store_entity.dart';

sealed class StoresState {
  const StoresState();
}

class StoresInitial extends StoresState {
  const StoresInitial();
}

class StoresLoading extends StoresState {
  const StoresLoading();
}

class StoresByCategorySuccess extends StoresState {
  final List<StoreEntity> stores;
  const StoresByCategorySuccess(this.stores);
}

class StoreProductsSuccess extends StoresState {
  final StoreEntity store;
  final List<ProductEntity> products;
  const StoreProductsSuccess({required this.store, required this.products});
}

class StoreDetailsSuccess extends StoresState {
  final StoreEntity store;
  const StoreDetailsSuccess(this.store);
}

class StoresError extends StoresState {
  final String message;
  const StoresError(this.message);
}
