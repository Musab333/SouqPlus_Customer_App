import 'package:souqplus_customer_app/features/checkout/data/models/order_request_model.dart';
import 'package:souqplus_customer_app/features/checkout/data/models/order_response_model.dart';

abstract class CheckoutRemoteDataSource {
  Future<OrderResponseModel> placeOrder(OrderRequestModel request);
}

class CheckoutRemoteDataSourceImpl implements CheckoutRemoteDataSource {
  @override
  Future<OrderResponseModel> placeOrder(OrderRequestModel request) async {
    // TODO: confirm exact endpoint path & payload with backend
    // final response = await ApiService.dio.post(ApiConstants.orders, data: request.toJson());
    // return OrderResponseModel.fromJson(response.data);

    await Future.delayed(const Duration(milliseconds: 800));
    return OrderResponseModel(
      orderId: 'ORD-${DateTime.now().millisecondsSinceEpoch.toString().substring(5)}',
      status: 'قيد المعالجة',
      totalAmount: request.totalAmount,
      paymentMethod: request.paymentMethod,
      createdAt: DateTime.now().toIso8601String(),
    );
  }
}
