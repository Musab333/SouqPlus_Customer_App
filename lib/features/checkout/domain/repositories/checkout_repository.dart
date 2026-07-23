import 'package:souqplus_customer_app/core/networking/api_result.dart';
import 'package:souqplus_customer_app/features/checkout/domain/entities/order_entity.dart';

abstract class CheckoutRepository {
  Future<ApiResult<OrderEntity>> placeOrder({
    required String address,
    required String paymentMethod,
    String? accountOrPhone,
    required double totalAmount,
  });
}
