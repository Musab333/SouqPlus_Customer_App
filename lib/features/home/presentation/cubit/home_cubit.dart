import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:souqplus_customer_app/core/networking/api_result.dart';
import 'package:souqplus_customer_app/features/home/data/datasources/home_remote_data_source.dart';
import 'package:souqplus_customer_app/features/home/data/repositories/home_repository_impl.dart';
import 'package:souqplus_customer_app/features/home/domain/entities/banner_entity.dart';
import 'package:souqplus_customer_app/features/home/domain/entities/category_entity.dart';
import 'package:souqplus_customer_app/features/home/domain/entities/product_entity.dart';
import 'package:souqplus_customer_app/features/home/domain/usecases/get_banners_usecase.dart';
import 'package:souqplus_customer_app/features/home/domain/usecases/get_categories_usecase.dart';
import 'package:souqplus_customer_app/features/home/domain/usecases/get_home_products_usecase.dart';
import 'package:souqplus_customer_app/features/home/presentation/cubit/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(const HomeInitial()) {
    final dataSource = HomeRemoteDataSourceImpl();
    final repo = HomeRepositoryImpl(dataSource);
    _getBannersUseCase = GetBannersUseCase(repo);
    _getCategoriesUseCase = GetCategoriesUseCase(repo);
    _getProductsUseCase = GetHomeProductsUseCase(repo);
  }

  late final GetBannersUseCase _getBannersUseCase;
  late final GetCategoriesUseCase _getCategoriesUseCase;
  late final GetHomeProductsUseCase _getProductsUseCase;

  Future<void> fetchHomeData() async {
    emit(const HomeLoading());

    final bannersRes = await _getBannersUseCase();
    final categoriesRes = await _getCategoriesUseCase();
    final productsRes = await _getProductsUseCase();

    if (bannersRes is Success<List<BannerEntity>> &&
        categoriesRes is Success<List<CategoryEntity>> &&
        productsRes is Success<List<ProductEntity>>) {
      emit(
        HomeSuccess(
          banners: bannersRes.data,
          categories: categoriesRes.data,
          products: productsRes.data,
        ),
      );
    } else {
      String msg = 'حدث خطأ في تحميل البيانات';
      if (bannersRes is Failure) msg = (bannersRes as Failure).error.message;
      else if (categoriesRes is Failure) msg = (categoriesRes as Failure).error.message;
      else if (productsRes is Failure) msg = (productsRes as Failure).error.message;

      emit(HomeError(msg));
    }
  }
}
