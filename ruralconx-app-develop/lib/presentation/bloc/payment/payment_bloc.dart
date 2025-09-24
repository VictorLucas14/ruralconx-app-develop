import 'dart:convert';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:ruralconx/utils/log.dart';
import 'package:http/http.dart' as http;

part 'payment_event.dart';
part 'payement_state.dart';

class PaymentBloc extends Bloc<PaymentEvent, PaymentState> {

  PaymentBloc() : super(Loaded()) {
    on<InitPaymentBloc>(_onInit);
    on<CreatePayment>(_onCreatePayment);
    on<ConfirmPayment>(_onConfirmPayment);
  }

  Future<void> _onInit(InitPaymentBloc event, Emitter<PaymentState> emit) async {
    emit(Loaded());
  }

  Future<void> _onCreatePayment(CreatePayment event, Emitter<PaymentState> emit) async {
    Log.event(runtimeType.toString(), event.toString());
    emit(CreatePaymentLoading());
    try {
      final paymentMethod = await Stripe.instance.createPaymentMethod(
        params: PaymentMethodParams.card(
          paymentMethodData: PaymentMethodData(
            billingDetails: event.billingDetails,
          ),
        ),
      );

      final paymentIntentResults = (await _callPayEndpointMethodId(
        useStripeSdk: true,
        paymentMethodId: paymentMethod.id,
        currency: 'usd',
        items: event.items,
      ))!;

      if (paymentIntentResults['error'] != null) {
        Log.error(paymentIntentResults['error']);
        emit(CreatePaymentFailure());
      }

      if (paymentIntentResults['clientSecret'] != null && paymentIntentResults['requiresAction'] == null) {
        emit(CreatePaymentSuccess());
      }

      if (paymentIntentResults['clientSecret'] != null && paymentIntentResults['requiresAction'] == true) {
        final String? clientSecret = paymentIntentResults['clientSecret'];
        add(ConfirmPayment(clientSecret: clientSecret));
      }

    } catch (error) {
      Log.info("Error in _onCreatePayment: " + error.toString());
      emit(CreatePaymentFailure());
    }
  }

  Future<void> _onConfirmPayment(ConfirmPayment event, Emitter<PaymentState> emit) async {
    emit(ConfirmPaymentLoading());
    try {
      final paymentIntent = await Stripe.instance.handleNextAction(event.clientSecret!);

      if (paymentIntent.status == PaymentIntentsStatus.RequiresConfirmation) {
        Map<String, dynamic> result = (await _callPayEndpointIntentId(paymentIntentId: paymentIntent.id))!;

        if (result['error'] != null) {
          emit(ConfirmPaymentFailure());
        }
        else {
          emit(ConfirmPaymentSuccess());
        }
      }
    } catch (error) {
      Log.info("Error in _onConfirmPayment: " + error.toString());
      emit(ConfirmPaymentFailure());
    }
  }

  Future<Map<String, dynamic>?> _callPayEndpointMethodId({
    required bool useStripeSdk,
    required String paymentMethodId,
    required String currency,
    List<Map<String, dynamic>>? items
  }) async {
    final url = Uri.parse("https://us-central1-ruralconx-dev.cloudfunctions.net/StripePayEndpointMethodId");

    final response = await http.post(
      url,
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: json.encode({
        'useStripeSdk': useStripeSdk,
        'paymentMethodId': paymentMethodId,
        'currency': currency,
        'items': items
      })
    );

    var body = json.decode(response.body);
    return body;
  }

  Future<Map<String, dynamic>?> _callPayEndpointIntentId({
    required String paymentIntentId,
  }) async {
    final url = Uri.parse("https://us-central1-ruralconx-dev.cloudfunctions.net/StripePayEndpointIntentId");

    final response = await http.post(
        url,
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: json.encode({
          'paymentIntentId': paymentIntentId,
        })
    );

    return json.decode(response.body);
  }

}
