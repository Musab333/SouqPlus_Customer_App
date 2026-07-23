import 'package:souqplus_customer_app/core/networking/api_result.dart';
import 'package:souqplus_customer_app/features/home/domain/entities/banner_entity.dart';
import 'package:souqplus_customer_app/features/home/domain/repositories/home_repository.dart';

class GetBannersUseCase {
  final HomeRepository _repository;
  GetBannersUseCase(this._repository);

  Future<ApiResult<List<BannerEntity>>> call() => _repository.getBanners();
}
