part of 'cart_bloc.dart';

abstract class CartState extends Equatable {
  const CartState();

  @override
  List<Object> get props => [];
}

class Loaded extends CartState { }

/// PAY CART

class PayCartLoading extends CartState { }

class PayCartFailure extends CartState { }

class PayCartSuccess extends CartState { }

/// CLEAN CART

class CleanCartLoading extends CartState { }

class CleanCartFailure extends CartState { }

class CleanCartSuccess extends CartState { }