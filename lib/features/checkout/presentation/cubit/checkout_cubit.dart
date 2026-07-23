import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:souqplus_customer_app/core/database/sqliteDB.dart';
import 'package:souqplus_customer_app/core/networking/api_result.dart';
import 'package:souqplus_customer_app/features/checkout/data/datasources/checkout_remote_data_source.dart';
import 'package:souqplus_customer_app/features/checkout/data/repositories/checkout_repository_impl.dart';
import 'package:souqplus_customer_app/features/checkout/domain/usecases/place_order_usecase.dart';
import 'package:souqplus_customer_app/features/checkout/presentation/cubit/checkout_state.dart';

class CheckoutCubit extends Cubit<CheckoutState> {
  CheckoutCubit() : super(const CheckoutInitial()) {
    final ds = CheckoutRemoteDataSourceImpl();
    final repo = CheckoutRepositoryImpl(ds);
    _placeOrderUseCase = PlaceOrderUseCase(repo);
  }

  late final PlaceOrderUseCase _placeOrderUseCase;
  final SQLiteDatabase _db = SQLiteDatabase();

  Future<void> confirmOrder({
    required String address,
    required String paymentMethod,
    String? accountOrPhone,
    required double totalAmount,
  }) async {
    emit(const CheckoutLoading());

    final res = await _placeOrderUseCase(
      address: address,
      paymentMethod: paymentMethod,
      accountOrPhone: accountOrPhone,
      totalAmount: totalAmount,
    );

    switch (res) {
      case Success(:final data):
        // Clear local cart upon successful checkout
        await _db.deleteData("DELETE FROM cart_items");
        emit(CheckoutSuccess(data));
      case Failure(:final error):
        emit(CheckoutError(error.message));
    }
  }
}
