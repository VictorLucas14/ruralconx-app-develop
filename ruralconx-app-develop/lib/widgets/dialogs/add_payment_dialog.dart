import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ruralconx/domain/entities/payment_method.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/dimen.dart';
import 'package:ruralconx/utils/icons.dart';
import 'package:ruralconx/widgets/buttons/rounded_button.dart';

class AddPaymentDialog {

  late BuildContext _context;
  Function? _onComplete;
  bool _savePaymentMethod = false;
  TextEditingController numberController = TextEditingController();
  TextEditingController ownerController = TextEditingController();
  TextEditingController monthController = TextEditingController();
  TextEditingController yearController = TextEditingController();
  TextEditingController cvcController = TextEditingController();

  AddPaymentDialog(BuildContext context, {Function? onComplete}) {
    _context = context;
    _onComplete = onComplete;
  }

  void show() {
    showModalBottomSheet<void>(
      context: _context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        _context = context;
        return Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: SizedBox(
            height: 370,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                const Padding(
                  padding: EdgeInsets.all(20),
                  child: Text('Nuevo método de pago', style: TextStyle(fontSize: Dimen.TEXT_LARGE)),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
                  child: _field(numberController, TextInputType.number, AppIcons.card, "Número de tarjeta", 16, [
                    FilteringTextInputFormatter.allow(RegExp("[0-9]")),
                  ]),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
                  child: _field(ownerController, TextInputType.text, AppIcons.profile, "Nombre del propietario", 20, [
                    FilteringTextInputFormatter.allow(RegExp("[a-zA-Z]")),
                  ]),
                ),
                Row(
                  children: [
                    Expanded(child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 5, 5, 0),
                      child: _field(monthController, TextInputType.number, null, "MM", 2, [
                        FilteringTextInputFormatter.allow(RegExp("[0-9]")),
                      ]),
                    )),
                    Expanded(child: Padding(
                      padding: const EdgeInsets.fromLTRB(5, 5, 20, 0),
                      child: _field(yearController, TextInputType.number, null, "AA", 2, [
                        FilteringTextInputFormatter.allow(RegExp("[0-9]")),
                      ]),
                    )),
                    const SizedBox(width: 50),
                    Expanded(child: Padding(
                      padding: const EdgeInsets.fromLTRB(0, 5, 20, 0),
                      child: _field(cvcController, TextInputType.number, null, "CVC", 3,[
                        FilteringTextInputFormatter.allow(RegExp("[0-9]")),
                      ] ),
                    )),
                  ],
                ),
                _switch(),
                _button()
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _field(TextEditingController controller, TextInputType type, IconData? icon, String hint, int maxLength, List<TextInputFormatter> inputFormatters) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
            color: AppColors.gray
        ),
      ),
      child: TextField(
        controller: controller,
        keyboardType: type,
        maxLength: maxLength,
        inputFormatters: inputFormatters,
        decoration: InputDecoration(
          counterText: "",
          contentPadding: icon != null? const EdgeInsets.only(top: 14): const EdgeInsets.symmetric(horizontal: 20),
          border: InputBorder.none,
          prefixIcon: icon != null? Icon(icon, color: AppColors.gray): null,
          hintText: hint,
          hintStyle: const TextStyle(color: AppColors.gray),
        ),
      ),
    );
  }

  Widget _switch() {
    return StatefulBuilder(
      builder: (BuildContext context, setState) => Padding(
        padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
        child: Row(
          children: [
            Switch.adaptive(
                activeColor: AppColors.blue,
                splashRadius: 50.0,
                value: _savePaymentMethod,
                onChanged: (value) {
                  setState((){
                    _savePaymentMethod = value;
                  });
                }
            ),
            const Text("Guardar para futuras compras")
          ],
        ),
      ),
    );
  }

  Widget _button() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SizedBox(
        width: double.infinity,
        child: RoundedButton(
          text: "Aceptar",
          color: AppColors.blue,
          onPressed: () {
            // TODO: comprobar que sea una tajeta válida
            if (numberController.text.isNotEmpty &&
                ownerController.text.isNotEmpty &&
                monthController.text.isNotEmpty &&
                yearController.text.isNotEmpty &&
                cvcController.text.isNotEmpty) {
              Navigator.pop(_context);
              _onComplete!(PaymentMethod(
                  ownerController.text,
                  numberController.text,
                  "01/${monthController.text}/20${yearController.text}"), _savePaymentMethod);
            }
          },
        ),
      ),
    );
  }

}