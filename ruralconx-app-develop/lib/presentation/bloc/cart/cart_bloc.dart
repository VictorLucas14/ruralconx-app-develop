import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ruralconx/domain/entities/space.dart';
import 'package:ruralconx/domain/usecases/cart/clean_cart_usecase.dart';
import 'package:ruralconx/domain/usecases/cart/pay_cart_usecase.dart';
import 'package:ruralconx/utils/log.dart';

part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {

  final PayCartUseCase _payCartUseCase = PayCartUseCase();
  final CleanCartUseCase _cleanCartUseCase = CleanCartUseCase();

  CartBloc(): super(PayCartLoading()) {
    on<InitCartBloc>(_onInit);
    on<PayCart>(_onPayCart);
    on<CleanCart>(_onCleanCart);
  }

  Future<void> _onInit(InitCartBloc event, Emitter<CartState> emit) async {
    emit(Loaded());
  }

  Future<void> _onPayCart(PayCart event, Emitter<CartState> emit) async {
    Log.event(runtimeType.toString(), event.toString());
    emit(PayCartLoading());
    try {
      final result = await _payCartUseCase.execute();
      result.fold(
          (failure) {
            emit(PayCartFailure());
          },
          (success) {
            emit(PayCartSuccess());
          }
      );
    } catch (error) {
      Log.info("Error in _onPayCart: " + error.toString());
      emit(PayCartFailure());
    }
  }

  Future<void> _onCleanCart(CleanCart event, Emitter<CartState> emit) async {
    Log.event(runtimeType.toString(), event.toString());
    emit(CleanCartLoading());
    try {
      final result = await _cleanCartUseCase.execute();
      result.fold(
          (failure) {
            emit(CleanCartFailure());
          },
          (success) {
            emit(CleanCartSuccess());
          }
      );
    } catch (error) {
      Log.info("Error in _onCleanCart: " + error.toString());
      emit(CleanCartFailure());
    }
  }

}