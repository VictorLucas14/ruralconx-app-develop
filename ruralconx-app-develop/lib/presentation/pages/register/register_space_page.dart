import 'package:flutter/material.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/icons.dart';
import 'package:ruralconx/utils/styles.dart';
import 'package:ruralconx/widgets/buttons/rounded_button.dart';

class RegisterSpacePage extends StatefulWidget {

  const RegisterSpacePage({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _RegisterSpacePageState();
}

class _RegisterSpacePageState extends State<RegisterSpacePage> {

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _streetController = TextEditingController();
  final TextEditingController _zipController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _nifController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmationController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    _nameController.dispose();
    _streetController.dispose();
    _zipController.dispose();
    _cityController.dispose();
    _nifController.dispose();
    _passwordController.dispose();
    _confirmationController.dispose();
  }

  void _onBackPressed() {
    Navigator.pop(context);
  }

  void _onSignUpPressed() {

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        child: Stack(
          children: [
            _background(),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                _title(),
                _form(),
                const SizedBox(height: 20)
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _background() {
    return Container(
        width: double.infinity,
        height: MediaQuery.of(context).size.height / 2,
        decoration: const BoxDecoration(
            color: AppColors.blue,
            borderRadius: BorderRadius.only(bottomLeft: Radius.circular(40), bottomRight: Radius.circular(40))
        )
    );
  }

  Widget _title() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: _onBackPressed,
            child: const Padding(
              padding: EdgeInsets.all(20),
              child: Icon(AppIcons.back, color: AppColors.white),
            ),
          ),
          Text("Registro", style: Styles.defaultGiganticBold(AppColors.white)),
          const Padding(
            padding: EdgeInsets.all(20),
            child: Icon(AppIcons.back, color: AppColors.transparent),
          ),
        ],
      ),
    );
  }

  Widget _form() {
    return Container(
      width: MediaQuery.of(context).size.width - 40,
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.all(Radius.circular(20)),
        boxShadow: [
          BoxShadow(color: AppColors.shadow, spreadRadius: 0, blurRadius: 5),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            child: _field(_nameController, TextInputType.text, AppIcons.house, "Nombre del espacio", 16, false),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            child: _field(_streetController, TextInputType.text, AppIcons.location, "Dirección", 16, false),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            child: _field(_zipController, TextInputType.number, AppIcons.zip, "Código postal", 16, false),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            child: _field(_cityController, TextInputType.text, AppIcons.city, "Ciudad", 16, false),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            child: _field(_nifController, TextInputType.text, AppIcons.document, "NIF", 16, false),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            child: _field(_passwordController, TextInputType.visiblePassword, AppIcons.password, "Contraseña", 16, true),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            child: _field(_passwordController, TextInputType.visiblePassword, AppIcons.password, "Confirmar contraseña", 16, true),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            child: SizedBox(
              width: double.infinity,
              child: RoundedButton(
                text: "Crear cuenta",
                color: AppColors.blue,
                onPressed: _onSignUpPressed,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _field(TextEditingController controller, TextInputType type, IconData icon, String hint, int maxLength, bool isPassword) {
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
        obscureText: isPassword,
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

}
