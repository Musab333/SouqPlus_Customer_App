class OrderRequestModel {
  final String address;
  final String paymentMethod;
  final String? accountOrPhone;
  final double totalAmount;

  const OrderRequestModel({
    required this.address,
    required this.paymentMethod,
    this.accountOrPhone,
    required this.totalAmount,
  });

  Map<String, dynamic> toJson() => {
        'address': address,
        'payment_method': paymentMethod,
        'account_or_phone': accountOrPhone,
        'total_amount': totalAmount,
      };
}
