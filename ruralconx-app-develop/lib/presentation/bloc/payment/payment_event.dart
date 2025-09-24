part of 'payment_bloc.dart';

abstract class PaymentEvent extends Equatable {

  const PaymentEvent();

  @override
  List<Object?> get props => [];
}

class InitPaymentBloc extends PaymentEvent {

  const InitPaymentBloc();

  @override
  List<Object> get props => [];
}

class CreatePayment extends PaymentEvent {

  final BillingDetails? billingDetails;
  final List<Map<String, dynamic>>? items;

  const CreatePayment({this.billingDetails, this.items});

  @override
  List<Object?> get props => [billingDetails, items];
}

class ConfirmPayment extends PaymentEvent {

  final String? clientSecret;

  const ConfirmPayment({this.clientSecret});

  @override
  List<Object?> get props => [clientSecret];
}
