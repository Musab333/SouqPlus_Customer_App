import 'package:souqplus_customer_app/core/networking/api_error_handler.dart';
import 'package:souqplus_customer_app/core/networking/api_result.dart';
import 'package:souqplus_customer_app/features/checkout/data/datasources/checkout_remote_data_source.dart';
import 'package:souqplus_customer_app/features/checkout/data/models/order_request_model.dart';
import 'package:souqplus_customer_app/features/checkout/domain/entities/order_entity.dart';
import 'package:souqplus_customer_app/features/checkout/domain/repositories/checkout_repository.dart';

class CheckoutRepositoryImpl implements CheckoutRepository {
  final CheckoutRemoteDataSource _dataSource;
  CheckoutRepositoryImpl(this._dataSource);

  @override
  Future<ApiResult<OrderEntity>> placeOrder({
    required String address,
    required String paymentMethod,
    String? accountOrPhone,
    required double totalAmount,
  }) async {
    try {
      final res = await _dataSource.placeOrder(
        OrderRequestModel(
          address: address,
          paymentMethod: paymentMethod,
          accountOrPhone: accountOrPhone,
          totalAmount: totalAmount,
        ),
      );
      return Success(res);
    } catch (e) {
      return Failure(ApiErrorHandler.handle(e));
    }
  }
}
