import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_stripe/flutter_stripe.dart' as stripe;
import 'package:ruralconx/domain/entities/booking.dart';
import 'package:ruralconx/domain/entities/discount.dart';
import 'package:ruralconx/domain/entities/service.dart';
import 'package:ruralconx/domain/entities/payment_method.dart';
import 'package:ruralconx/domain/entities/space.dart';
import 'package:ruralconx/presentation/bloc/booking/booking_bloc.dart';
import 'package:ruralconx/presentation/bloc/cart/cart_bloc.dart';
import 'package:ruralconx/presentation/bloc/payment/payment_bloc.dart';
import 'package:ruralconx/presentation/pages/payment/payment_page.dart';
import 'package:ruralconx/presentation/pages/result/result_page.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/dimen.dart';
import 'package:ruralconx/utils/icons.dart';
import 'package:ruralconx/utils/log.dart';
import 'package:ruralconx/utils/mock.dart';
import 'package:ruralconx/utils/parser.dart';
import 'package:ruralconx/utils/session.dart';
import 'package:ruralconx/utils/styles.dart';
import 'package:ruralconx/widgets/buttons/rounded_button.dart';

/// ----------------------------------------------------------------------------
/// BUILDER
/// ----------------------------------------------------------------------------

class CartPage extends StatefulWidget {

  final Space? space;
  final List<Booking>? bookings;
  final List<Service>? services;
  final Discount? discount;

  const CartPage({Key? key, this.space, this.bookings, this.services, this.discount}): super(key: key);

  @override
  State<StatefulWidget> createState() => _CartPageState();

}

class _CartPageState extends State<CartPage> {

  late BuildContext _paymentContext, _cartContext, _bookingContext;
  late List<PaymentMethod> _paymentMethods;
  PaymentMethod? _paymentMethod;
  double _bookingPrice = 0;
  double _servicesPrice = 0;
  double _totalPrice = 0;
  stripe.CardFormEditController? controller;

  @override
  void initState() {
    super.initState();
    _paymentMethods = Mock.getPaymentMethods();
    if (_paymentMethods.length > 1) {
      _paymentMethod = _paymentMethods[1];
    }

    // Calculate booking price
    for (Booking booking in widget.bookings!) {
      _bookingPrice = _bookingPrice + booking.seatPrice!;
    }

    // Calculate services price
    for (var service in widget.services!) {
      _servicesPrice = _servicesPrice + (service.price! * service.amount!);
    }

    // Calculate total price
    _totalPrice = _bookingPrice - (_bookingPrice * widget.discount!.value!) + _servicesPrice;

    /*_controller = stripe.CardFormEditController(
      //initialDetails: state.cardFieldInputDetails,
        initialDetails: const stripe.CardFieldInputDetails(
          number: "4242424242424242",
          expiryMonth: 10,
          expiryYear: 33,
          cvc: "123",
          last4: "4242",
          complete: true,
          postalCode: "28100",
          brand: "visa",
        )
    );*/

    controller = stripe.CardFormEditController(
      initialDetails: const stripe.CardFieldInputDetails(complete: false),
    );
  }

  void _onBackPressed() {
    Navigator.pop(context);
  }

  void _onPaymentMethodPressed() {
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => const StripePage()
        )
    );
    /*showModalBottomSheet<int>(
      backgroundColor: Colors.transparent,
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: MediaQuery.of(context).viewInsets,
          child: PaymentMethodsDialog(
            paymentMethods: _paymentMethods,
            onComplete: (paymentMethod) {
              if (paymentMethod.number.isEmpty) {
                AddPaymentDialog(context, onComplete: (newPaymentMethod, savePaymentMethod) {
                  setState(() {
                    _paymentMethod = newPaymentMethod;
                  });
                }).show();
              }
              else {
                setState(() {
                  _paymentMethod = paymentMethod;
                });
              }
            },
          ),
        );
      },
    );*/
  }

  Future<void> _onBuyPressed() async {
    Navigator.push(
      context,
      MaterialPageRoute(
          builder: (context) => const ResultPage()),
    );
    //TODO: arreglar
    /*showModalBottomSheet<int>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      builder: (context) {
        return SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                stripe.CardFormField(
                  controller: controller,
                  countryCode: 'ES',
                  style: stripe.CardFormStyle(
                    //backgroundColor: AppColors.transparent,
                    cursorColor: AppColors.gray,
                    textColor: AppColors.black,
                    placeholderColor: AppColors.gray,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                  child: SizedBox(
                    width: double.infinity,
                    child: RoundedButton(
                      text: "Pagar",
                      color: AppColors.blue,
                      onPressed: _onPayPressed,
                    ),
                  ),
                )
              ],
            ),
          ),
        );
      },
    );*/
  }

  Future<void> _onPayPressed() async {
    if (controller!.details.complete) {
      _paymentContext.read<PaymentBloc>().add(CreatePayment(
          billingDetails: stripe.BillingDetails(email: Session.profile.email),
          items: [{ 'id': '0', 'price': _totalPrice }]
      ));
    }
  }

/// ----------------------------------------------------------------------------
/// LISTENER
/// ----------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => PaymentBloc()..add(const InitPaymentBloc())),
          BlocProvider(create: (context) => CartBloc()..add(const InitCartBloc())),
          BlocProvider(create: (context) => BookingBloc()..add(const InitBookingBloc())),
        ],
        child: MultiBlocListener(
          listeners: [
            BlocListener<PaymentBloc, PaymentState>(
              listener: (context, state) {
                Log.state(context, state);
                _paymentContext = context;

                if (state is CreatePaymentLoading) {

                } else if (state is CreatePaymentFailure) {

                } else if (state is CreatePaymentSuccess) {
                  _bookingContext.read<BookingBloc>().add(SaveBooking(
                    bookings: widget.bookings
                  ));
                } else if (state is ConfirmPaymentLoading) {

                } else if (state is ConfirmPaymentFailure) {

                } else if (state is ConfirmPaymentSuccess) {
                  _bookingContext.read<BookingBloc>().add(SaveBooking(
                      bookings: widget.bookings
                  ));
                }
              },
            ),
            BlocListener<CartBloc, CartState>(
              listener: (context, state) {
                Log.state(context, state);
                _cartContext = context;

                if (state is PayCartLoading) {

                } else if (state is PayCartFailure) {

                } else if (state is PayCartSuccess) {

                } else if (state is CleanCartLoading) {

                } else if (state is CleanCartFailure) {

                } else if (state is CleanCartSuccess) {

                }
              },
            ),
            BlocListener<BookingBloc, BookingState>(
              listener: (context, state) {
                Log.state(context, state);
                _bookingContext = context;

                if (state is SaveBookingLoading) {

                } else if (state is SaveBookingFailure) {

                } else if (state is SaveBookingSuccess) {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const ResultPage()
                      )
                  );
                }
              },
            )
          ],
          child: _screen(),
        )
    );

  }

/// ----------------------------------------------------------------------------
/// VIEW
/// ----------------------------------------------------------------------------

  Widget _screen() {
    return Scaffold(
      appBar: _appBar() as PreferredSizeWidget?,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _card(),
                const SizedBox(height: 20),
                _line(),
                const SizedBox(height: 10),
                //_paymentMethodInfo(),
                //const SizedBox(height: 10),
                //_line(),
                //const SizedBox(height: 10),
                //_promotion(),
                //const SizedBox(height: 10),
                //_line(),
                //const SizedBox(height: 10),
                const Text("*El resto de la compra se pagará en el establecimiento.",style: TextStyle(fontSize: Dimen.TEXT_SMALL, fontStyle: FontStyle.italic, color: AppColors.grayDark)),
              ],
            ),
          ),
          _button()
        ],
      ),
    );
  }

  Widget _appBar() {
    return AppBar(
        elevation: 0,
        backgroundColor: AppColors.transparent,
        leading: IconButton(
            icon: const Icon(AppIcons.back, color: AppColors.black),
            onPressed: _onBackPressed),
        title: const Text(
          "Resumen",
          style: TextStyle(color: AppColors.black),
        ));
  }

  Widget _line() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Container(
        height: 1,
        width: double.infinity,
        color: AppColors.grayLight,
      ),
    );
  }

  Widget _card() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppColors.white,
        boxShadow: const [
          BoxShadow(
            blurRadius: 5,
            spreadRadius: 2,
            color: AppColors.grayLight,
          )
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Text(widget.space!.name!, style: Styles.defaultLargeBold(AppColors.black)),
            ),

            _item(AppIcons.calendar, "x${widget.bookings!.length} Días reservados", _bookingPrice, AppColors.black),

            if (widget.discount!.numOfDays != 1)
              _item(AppIcons.check, "Descuento de ${widget.discount!.numOfDays} días", -(_bookingPrice * widget.discount!.value!), AppColors.greenDark),

            for (var service in widget.services!)
              _item(AppIcons.arrow_right, "x${service.amount} ${service.title}", service.amount! * service.price!, AppColors.black),

            _line(),

            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Total", style: Styles.defaultNormal(AppColors.black)),
                  Text("$_totalPrice€", style: Styles.defaultNormal(AppColors.black))
                ],
              ),
            ),

            _line(),

            Padding(
              padding: const EdgeInsets.only(top: 10, bottom: 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("A pagar ahora", style: Styles.defaultLargeBold(AppColors.black)),
                  Text("${_totalPrice/10}€", style: Styles.defaultLargeBold(AppColors.black))
                ],
              ),
            ),

          ],
        ),
      ),
    );
  }

  Widget _item(IconData icon, String text, double price, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              if (icon != null) Icon(icon, color: color),
              if (icon != null) const SizedBox(width: 5),
              Text(text, style: Styles.defaultNormal(color)),
            ],
          ),
          Text("$price€", style: Styles.defaultNormal(color))
        ],
      ),
    );
  }

  Widget _paymentMethodInfo() {
    return GestureDetector(
      onTap: _onPaymentMethodPressed,
      child: Container(
        color: AppColors.transparent,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const Icon(AppIcons.card),
                const SizedBox(width: 20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Método de pago", style: Styles.defaultNormal(AppColors.grayDark)),
                    if (_paymentMethod != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Text(Parser.getCardNumberHidden(_paymentMethod!.number)),
                      )
                  ],
                ),
              ],
            ),
            Text("Editar", style: Styles.defaultNormal(AppColors.blue))
          ],
        ),
      ),
    );
  }

  Widget _promotion() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            const Icon(AppIcons.discount),
            const SizedBox(width: 20),
            Column(
              children: [
                Text("Código promocional", style: Styles.defaultNormal(AppColors.grayDark)),
                //const SizedBox(height: 10),
                //Text("Tarjeta **** 0669")
              ],
            ),
          ],
        ),
        Text("Editar", style: Styles.defaultNormal(AppColors.blue))
      ],
    );
  }

  Widget _button() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        child: SizedBox(
          width: double.infinity,
          child: RoundedButton(
            text: "Comprar",
            color: AppColors.blue,
            onPressed: _onBuyPressed,
          ),
        ),
      ),
    );
  }

}