import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:souqplus_customer_app/core/networking/api_result.dart';
import 'package:souqplus_customer_app/features/categories/data/repositories/categories_repository_impl.dart';
import 'package:souqplus_customer_app/features/categories/domain/usecases/get_all_categories_usecase.dart';
import 'package:souqplus_customer_app/features/categories/presentation/cubit/categories_state.dart';
import 'package:souqplus_customer_app/features/home/data/datasources/home_remote_data_source.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  CategoriesCubit() : super(const CategoriesInitial()) {
    final dataSource = HomeRemoteDataSourceImpl();
    final repo = CategoriesRepositoryImpl(dataSource);
    _useCase = GetAllCategoriesUseCase(repo);
  }

  late final GetAllCategoriesUseCase _useCase;

  Future<void> fetchCategories() async {
    emit(const CategoriesLoading());
    final result = await _useCase();

    switch (result) {
      case Success(:final data):
        emit(CategoriesSuccess(data));
      case Failure(:final error):
        emit(CategoriesError(error.message));
    }
  }
}
