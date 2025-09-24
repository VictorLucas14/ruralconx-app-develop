part of 'payment_bloc.dart';

abstract class PaymentState extends Equatable {

  final CardFieldInputDetails cardFieldInputDetails;

  const PaymentState({this.cardFieldInputDetails = const CardFieldInputDetails(complete: false)});

  @override
  List<Object> get props => [];
}

class Loaded extends PaymentState { }

/// CREATE PAYMENT

class CreatePaymentLoading extends PaymentState { }

class CreatePaymentFailure extends PaymentState { }

class CreatePaymentSuccess extends PaymentState { }

/// CONFIRM PAYMENT

class ConfirmPaymentLoading extends PaymentState { }

class ConfirmPaymentFailure extends PaymentState { }

class ConfirmPaymentSuccess extends PaymentState { }
