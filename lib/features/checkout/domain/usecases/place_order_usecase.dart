import 'package:souqplus_customer_app/core/networking/api_result.dart';
import 'package:souqplus_customer_app/features/checkout/domain/entities/order_entity.dart';
import 'package:souqplus_customer_app/features/checkout/domain/repositories/checkout_repository.dart';

class PlaceOrderUseCase {
  final CheckoutRepository _repository;
  PlaceOrderUseCase(this._repository);

  Future<ApiResult<OrderEntity>> call({
    required String address,
    required String paymentMethod,
    String? accountOrPhone,
    required double totalAmount,
  }) {
    return _repository.placeOrder(
      address: address,
      paymentMethod: paymentMethod,
      accountOrPhone: accountOrPhone,
      totalAmount: totalAmount,
    );
  }
}
