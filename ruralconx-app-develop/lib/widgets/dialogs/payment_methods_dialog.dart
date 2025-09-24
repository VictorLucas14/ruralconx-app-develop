import 'package:flutter/material.dart';
import 'package:ruralconx/domain/entities/payment_method.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/widgets/buttons/rounded_button.dart';
import 'package:ruralconx/widgets/items/payment_method_item.dart';

class PaymentMethodsDialog extends StatefulWidget {

  final List<PaymentMethod> paymentMethods;
  final Function? onComplete;

  const PaymentMethodsDialog({
    Key? key,
    required this.paymentMethods,
    this.onComplete
  }) : super(key: key);

  @override
  State<StatefulWidget> createState() => _PaymentMethodsDialogState();

}

class _PaymentMethodsDialogState extends State<PaymentMethodsDialog> {

  int _currentCard = 1;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        _options(),
        _cards(),
      ],
    );
  }

  Widget _cards() {
    return SizedBox(
      height: (MediaQuery.of(context).size.width * 0.8) / 1.66,
      child: PageView.builder(
          controller: PageController(
            viewportFraction: 0.8,
            initialPage: 1,
          ),
          onPageChanged: (currentPage) {
            _currentCard = currentPage;
          },
          itemCount: widget.paymentMethods.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: PaymentMethodItem(
                  paymentMethod: widget.paymentMethods[index],
                  isSelected: false,
                  onPressed: () {

                  }),
            );
          }),
    );
  }

  Widget _options() {
    return Container(
      margin: const EdgeInsets.only(top: 100),
      height: 200,
      child: Container(
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
          color: AppColors.white,
        ),
        child: Container(
          margin: const EdgeInsets.only(top: 100),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              //const SizedBox(height: 20),
              //_addButton(),
              const SizedBox(height: 20),
              _acceptButton()
            ],
          ),
        ),
      ),
    );
  }

  Widget _acceptButton() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        width: MediaQuery.of(context).size.width * 0.8,
        padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
        child: SizedBox(
          width: double.infinity,
          child: RoundedButton(
            text: "Aceptar",
            color: AppColors.blue,
            onPressed: () {
              Navigator.pop(context);
              widget.onComplete!(widget.paymentMethods[_currentCard]);
            },
          ),
        ),
      ),
    );
  }

}