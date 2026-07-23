import 'package:souqplus_customer_app/features/checkout/domain/entities/order_entity.dart';

class OrderResponseModel extends OrderEntity {
  const OrderResponseModel({
    required super.orderId,
    required super.status,
    required super.totalAmount,
    required super.paymentMethod,
    required super.createdAt,
  });

  factory OrderResponseModel.fromJson(Map<String, dynamic> json) {
    return OrderResponseModel(
      orderId: json['order_id']?.toString() ?? 'ORD-${DateTime.now().millisecondsSinceEpoch}',
      status: json['status'] as String? ?? 'confirmed',
      totalAmount: (json['total_amount'] as num?)?.toDouble() ?? 0.0,
      paymentMethod: json['payment_method'] as String? ?? 'cash',
      createdAt: json['created_at'] as String? ?? DateTime.now().toIso8601String(),
    );
  }
}
