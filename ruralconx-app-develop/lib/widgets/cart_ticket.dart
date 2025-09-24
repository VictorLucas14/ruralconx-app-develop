import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ruralconx/domain/entities/discount.dart';
import 'package:ruralconx/domain/entities/service.dart';
import 'package:ruralconx/domain/entities/payment_method.dart';
import 'package:ruralconx/domain/entities/space.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/dimen.dart';
import 'package:ruralconx/utils/icons.dart';
import 'package:ruralconx/utils/parser.dart';
import 'package:ruralconx/utils/styles.dart';
import 'package:ruralconx/widgets/custom_ticket.dart';
import 'package:ruralconx/widgets/image_viewer.dart';
import 'package:ruralconx/widgets/items/bill_date_item.dart';
import 'package:ruralconx/widgets/items/bill_item.dart';

class CartTicket extends StatelessWidget {

  final Space space;
  final List<DateTime> days;
  final Discount? price;
  final List<Service>? services;
  final PaymentMethod? paymentMethod;
  final Function? onPaymentMethodPressed;
  final Function? onPayPressed;

  final double _blurRadius = 5;
  final Offset _shadowOffset = const Offset(0, 4);

  const CartTicket({Key? key, required this.space, required this.days, this.price, this.services, this.paymentMethod, this.onPaymentMethodPressed, this.onPayPressed}): super(key: key);

  double _getTotalPrice() {
    // Add booking price
    double total = days.length * price!.value!.toDouble();

    // Apply point discounts

    // Add services
    for (Service service in services!) {
      total = total + service.amount! * service.price!;
    }

    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Expanded(
          child: CustomTicket(
            innerRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20)
            ),
            outerRadius: const BorderRadius.all(Radius.circular(20)),
            boxShadow: [
              BoxShadow(
                offset: _shadowOffset,
                blurRadius: _blurRadius,
                spreadRadius: 2,
                color: AppColors.grayLight,
              )
            ],
            child: _bill(context),
          ),
        ),
        CustomTicket(
          innerRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20)
          ),
          outerRadius: const BorderRadius.all(Radius.circular(20)),
          boxShadow: [
            BoxShadow(
              offset: _shadowOffset,
              blurRadius: _blurRadius,
              spreadRadius: 2,
              color: AppColors.grayLight,
            )
          ],
          child: Container(
            color: AppColors.white,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
                  child: BillItem(
                      left: "Total",
                      right: "${_getTotalPrice()}€"),
                ),
                const Divider(height: 0.0),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
                  child: BillItem(
                      left: "A pagar ahora",
                      right: "${_getTotalPrice() / 10}€",
                      bold: true),
                ),
                const Divider(height: 0.0),
                _button()
              ],
            ),
          ),
        )
      ],
    );
  }

  Widget _bill(BuildContext context) {
    return Container(
      width: double.infinity,
      height: MediaQuery.of(context).size.height /2,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      color: AppColors.white,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Text(space.name!, style: const TextStyle(fontSize: Dimen.TEXT_EXTRA_LARGE, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            _image(context),
            const SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: _field("Nombre", "John Doe")),
                Expanded(child: _field("Precio por día", "${price!.value}€")),
              ],
            ),
            const SizedBox(height: 25),
            Text("Días reservados (${days.length})", style: Styles.defaultNormalBold(AppColors.black)),
            const SizedBox(height: 10),
            Wrap(
              direction: Axis.horizontal,
              children: _dayList(),
            ),
            const SizedBox(height: 25),
            if (services != null && services!.isNotEmpty) _services()
          ],
        ),
      ),
    );
  }

  Widget _image(BuildContext context) {
    double width = MediaQuery.of(context).size.width - 80;
    double height = width / (16/9);
    return ImageViewer(path: space.images![0], width: width, height: height, radius: 10, fit: BoxFit.fitWidth);
  }

  Widget _field(String title, String description) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Styles.defaultNormalBold(AppColors.black)),
        const SizedBox(height: 10),
        Text(description, style: Styles.defaultNormal(AppColors.black)),
      ],
    );
  }

  List<Widget> _dayList() {
    List<Widget> list = [];
    for (int i = 0; i < days.length; i++) {
      Widget item = BillDateItem(
        date: days[i],
      );
      list.add(item);
    }
    return list;
  }

  Widget _services() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Servicios", style: TextStyle(fontSize: Dimen.TEXT_NORMAL, fontWeight: FontWeight.bold)),
        ListView.builder(
            physics: const BouncingScrollPhysics(),
            shrinkWrap: true,
            itemCount: services!.length,
            scrollDirection: Axis.vertical,
            itemBuilder: (context, index) {
              return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: BillItem(
                      left: "${services![index].amount} x ${services![index].title}",
                      right: " ${services![index].amount! * services![index].price!}€")
              );
            }),
      ],
    );
  }

  Widget _price() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 30, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BillItem(
              left: "Total",
              right: "${_getTotalPrice()}€"),
          const SizedBox(height: 10),
          const Divider(height: 0.0),
          BillItem(
              left: "A pagar ahora",
              right: "${_getTotalPrice() / 10}€",
              bold: true),
          //const SizedBox(height: 10),
          //const Text("*El resto de la reserva se pagará en el establecimiento",style: TextStyle(fontSize: Dimen.TEXT_SMALL, fontStyle: FontStyle.italic))
        ],
      )
    );
  }

  Widget _paymentMethod() {
    return GestureDetector(
      onTap: onPaymentMethodPressed as void Function()?,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: paymentMethod == null
          ? const Text(
              'Seleccionar método de pago',
              style: TextStyle(fontSize: Dimen.TEXT_NORMAL, fontStyle: FontStyle.italic),
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  paymentMethod!.number == "Google Pay"
                        ? SvgPicture.asset(
                            "assets/svg/google.svg",
                            width: 20,
                            height: 20,
                          )
                      : const Icon(AppIcons.card),
                  const SizedBox(width: 10),
                  Text(
                      Parser.getCardNumberHidden(paymentMethod!.number),
                      style: const TextStyle(fontSize: Dimen.TEXT_NORMAL),
                    ),
                ],
            ),
      ),
    );
  }

  Widget _button() {
    return GestureDetector(
      onTap: onPayPressed as void Function()?,
      child: Container(
        width: double.infinity,
        color: paymentMethod == null? AppColors.gray: AppColors.blue,
        padding: const EdgeInsets.symmetric(vertical: 15),
        child: const Center(
          child: Text(
            'PAGAR',
            style: TextStyle(color: Colors.white, fontSize: Dimen.TEXT_NORMAL),
          ),
        ),
      ),
    );
  }

}
