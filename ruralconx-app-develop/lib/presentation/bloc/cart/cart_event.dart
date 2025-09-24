part of 'cart_bloc.dart';

abstract class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object> get props => [];
}

class InitCartBloc extends CartEvent {

  const InitCartBloc();

  @override
  List<Object> get props => [];
}

class PayCart extends CartEvent {
  final Space? space;
  final List<DateTime>? days;

  const PayCart({this.space, this.days});

  @override
  List<Object> get props => [];
}

class CleanCart extends CartEvent {
  const CleanCart();

  @override
  List<Object> get props => [];
}