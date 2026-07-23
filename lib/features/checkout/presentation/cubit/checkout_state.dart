import 'package:souqplus_customer_app/features/checkout/domain/entities/order_entity.dart';

sealed class CheckoutState {
  const CheckoutState();
}

class CheckoutInitial extends CheckoutState {
  const CheckoutInitial();
}

class CheckoutLoading extends CheckoutState {
  const CheckoutLoading();
}

class CheckoutSuccess extends CheckoutState {
  final OrderEntity order;
  const CheckoutSuccess(this.order);
}

class CheckoutError extends CheckoutState {
  final String message;
  const CheckoutError(this.message);
}
