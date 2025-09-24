import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ruralconx/domain/entities/payment_method.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/dimen.dart';
import 'package:ruralconx/utils/icons.dart';
import 'package:ruralconx/utils/parser.dart';

class PaymentMethodItem extends StatelessWidget {

  final PaymentMethod paymentMethod;
  final bool isSelected;
  final Function? onPressed;

  const PaymentMethodItem({Key? key, required this.paymentMethod, this.isSelected = false, this.onPressed}): super(key: key);

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width - 40;
    double height = width * 0.5;
    return GestureDetector(
      onTap: onPressed as void Function()?,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
            border: Border.all(
              color: isSelected? AppColors.green: AppColors.transparent,
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.black.withAlpha(75),
                spreadRadius: 0.5,
                blurRadius: 5,
                offset: const Offset(0, 2),
              ),
            ],
            color: AppColors.background,
            borderRadius: const BorderRadius.all(Radius.circular(15))
        ),
        child: _data(context),
      ),
    );
  }

  Widget _data(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      child: paymentMethod.number == ""
          ? _addButton()
            : paymentMethod.number == "Google Pay"
                ? _googlePay(context)
                : _creditCard(),
    );
  }

  Widget _creditCard() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _cardType(),
        _cardIcon(),
        _cardNumber(),
        _cardInfo()
      ],
    );
  }

  Widget _cardType() {
    return Expanded(
        child: Align(
            alignment: Alignment.centerRight,
            child: SizedBox(
              width: 40,
              height: 50,
              child: paymentMethod.number.startsWith("4")
                ? SvgPicture.asset(
                    "assets/svg/visa.svg",
                    color: AppColors.visa,
                  )
                : SvgPicture.asset(
                    "assets/svg/mastercard.svg",
                  ),
            )
        )
    );
  }

  Widget _cardIcon() {
    return Expanded(child: SizedBox(
      width: 30,
      height: 30,
      child: SvgPicture.asset(
          "assets/svg/chip.svg",
          color: AppColors.black,
      ),
    ));
  }

  Widget _cardNumber() {
    return Expanded(
        child: Text(Parser.getCardNumberFormatted(paymentMethod.number)));
  }

  Widget _cardInfo() {
    return Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Owner", style: TextStyle(fontSize: Dimen.TEXT_SMALL)),
              Text(paymentMethod.owner)
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text("Expiry", style: TextStyle(fontSize: Dimen.TEXT_SMALL)),
              Text(paymentMethod.date)
            ],
          )
        ],
      ),
    );
  }

  Widget _googlePay(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(MediaQuery.of(context).size.width / 7),
      child: SvgPicture.asset(
        "assets/svg/gpay.svg",
      ),
    );
  }

  Widget _addButton() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const [
        Icon(AppIcons.add, size: 50),
        SizedBox(height: 10),
        Text("Añadir método de pago", style: TextStyle(fontWeight: FontWeight.bold))
      ],
    );
  }

}
