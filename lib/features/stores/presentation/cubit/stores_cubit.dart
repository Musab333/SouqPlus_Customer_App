import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:souqplus_customer_app/core/networking/api_result.dart';
import 'package:souqplus_customer_app/features/home/domain/entities/product_entity.dart';
import 'package:souqplus_customer_app/features/stores/data/datasources/stores_remote_data_source.dart';
import 'package:souqplus_customer_app/features/stores/data/repositories/stores_repository_impl.dart';
import 'package:souqplus_customer_app/features/stores/domain/entities/store_entity.dart';
import 'package:souqplus_customer_app/features/stores/domain/usecases/get_store_details_usecase.dart';
import 'package:souqplus_customer_app/features/stores/domain/usecases/get_store_products_usecase.dart';
import 'package:souqplus_customer_app/features/stores/domain/usecases/get_stores_by_category_usecase.dart';
import 'package:souqplus_customer_app/features/stores/presentation/cubit/stores_state.dart';

class StoresCubit extends Cubit<StoresState> {
  StoresCubit() : super(const StoresInitial()) {
    final ds = StoresRemoteDataSourceImpl();
    final repo = StoresRepositoryImpl(ds);
    _getStoresByCategoryUseCase = GetStoresByCategoryUseCase(repo);
    _getStoreDetailsUseCase = GetStoreDetailsUseCase(repo);
    _getStoreProductsUseCase = GetStoreProductsUseCase(repo);
  }

  late final GetStoresByCategoryUseCase _getStoresByCategoryUseCase;
  late final GetStoreDetailsUseCase _getStoreDetailsUseCase;
  late final GetStoreProductsUseCase _getStoreProductsUseCase;

  Future<void> fetchStoresByCategory(String categoryId) async {
    emit(const StoresLoading());
    final res = await _getStoresByCategoryUseCase(categoryId);
    switch (res) {
      case Success(:final data):
        emit(StoresByCategorySuccess(data));
      case Failure(:final error):
        emit(StoresError(error.message));
    }
  }

  Future<void> fetchStoreProducts(String storeId) async {
    emit(const StoresLoading());
    final storeRes = await _getStoreDetailsUseCase(storeId);
    final productsRes = await _getStoreProductsUseCase(storeId);

    if (storeRes is Success<StoreEntity> && productsRes is Success<List<ProductEntity>>) {
      emit(StoreProductsSuccess(
        store: storeRes.data,
        products: productsRes.data,
      ));
    } else {
      String msg = 'حدث خطأ أثناء تحميل بيانات المتجر';
      if (storeRes is Failure) msg = (storeRes as Failure).error.message;
      else if (productsRes is Failure) msg = (productsRes as Failure).error.message;
      emit(StoresError(msg));
    }
  }

  Future<void> fetchStoreDetails(String storeId) async {
    emit(const StoresLoading());
    final res = await _getStoreDetailsUseCase(storeId);
    switch (res) {
      case Success(:final data):
        emit(StoreDetailsSuccess(data));
      case Failure(:final error):
        emit(StoresError(error.message));
    }
  }
}
