class OrderEntity {
  final String orderId;
  final String status;
  final double totalAmount;
  final String paymentMethod;
  final String createdAt;

  const OrderEntity({
    required this.orderId,
    required this.status,
    required this.totalAmount,
    required this.paymentMethod,
    required this.createdAt,
  });
}
