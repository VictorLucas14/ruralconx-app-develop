import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ruralconx/presentation/bloc/register/register_bloc.dart';
import 'package:ruralconx/presentation/bloc/register/register_error.dart';
import 'package:ruralconx/presentation/bloc/user/user_bloc.dart';
import 'package:ruralconx/presentation/pages/register/register_space_page.dart';
import 'package:ruralconx/presentation/widgets/dialogs/info_dialog.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/dimen.dart';
import 'package:ruralconx/utils/icons.dart';
import 'package:ruralconx/utils/log.dart';
import 'package:ruralconx/utils/styles.dart';
import 'package:ruralconx/utils/toast.dart';
import 'package:ruralconx/widgets/buttons/rounded_button.dart';

/// ----------------------------------------------------------------------------
/// BUILDER
/// ----------------------------------------------------------------------------

class RegisterUserPage extends StatefulWidget {

  const RegisterUserPage({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _RegisterUserPageState();
}

class _RegisterUserPageState extends State<RegisterUserPage> {

  late BuildContext _registerBloc, _userBloc;
  bool? _isLoading = false, _termsOk = false;
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _dateOfBirthController = TextEditingController();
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
    _emailController.dispose();
    _passwordController.dispose();
    _confirmationController.dispose();
  }

  void _onBackPressed() {
    Navigator.pop(context);
  }

  void _onTermsPressed() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) {
          return Container();
        },
      ),
    );
  }

  void _onSignUpPressed() {
    _registerBloc.read<RegisterBloc>().add(SignUp(
      name: _nameController.text,
      email: _emailController.text,
      dateOfBirth: _dateOfBirthController.text,
      password: _passwordController.text,
      confirmation: _confirmationController.text,
      terms: _termsOk
    ));
  }

  void _onBusinessPressed() {
    Navigator.push(
      context,
      MaterialPageRoute(
          builder: (context) => const RegisterSpacePage()),
    );
  }

/// ----------------------------------------------------------------------------
/// LISTENER
/// ----------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => RegisterBloc()..add(const InitRegisterBloc())),
          BlocProvider(create: (context) => UserBloc()..add(const InitUserBloc())),
        ],
        child: MultiBlocListener(
          listeners: [
            BlocListener<RegisterBloc, RegisterState>(
                listener: (context, state) {
                  Log.state(context, state);
                  _registerBloc = context;

                  /// Sign Up
                  if (state is SignUpLoading) {
                    setState(() {
                      _isLoading = true;
                    });
                  } else if (state is SignUpFailure) {
                    setState(() {
                      _isLoading = false;
                    });

                    switch (state.error) {
                    /// Empty field
                      case RegisterError.EMPTY_FIELD:
                        Toast.warning(context, "Debes rellenar todos los campos");
                        break;

                    /// Invalid email
                      case RegisterError.INVALID_EMAIL:
                        Toast.warning(context, "El email no tiene un formato válido");
                        break;

                    /// Invalid password length
                      case RegisterError.INVALID_PASSWORD_LENGTH:
                        Toast.warning(context, "La contraseña es demasiado corta");
                        break;

                    /// Invalid password confirmation
                      case RegisterError.INVALID_CONFIRMATION:
                        Toast.warning(context, "Las contraseñas no coinciden");
                        break;

                    /// Terms & Conditions
                      case RegisterError.ERROR_TERMS:
                        Toast.warning(context, "Debes aceptar los Términos y Condiciones");
                        break;

                    /// Email in use
                      case RegisterError.EMAIL_IN_USE:
                        Toast.error(context, "El email ya está en uso");
                        break;

                      case RegisterError.ERROR_API:
                        Toast.error(context, "No se ha podido completar la operación");
                        break;
                    }
                  } else if (state is SignUpSuccess) {
                    setState(() {
                      _isLoading = false;
                    });
                    InfoDialog(context, "Solicitud recibida",
                        "Un link de confirmación se ha enviado a" + "\n\n${_emailController.text}")
                        .show();
                    _userBloc.read<UserBloc>().add(CreateUser(
                        id: state.userId,
                        name: _nameController.text,
                        email: _emailController.text,
                        dateOfBirth: _dateOfBirthController.text));
                    _nameController.clear();
                    _emailController.clear();
                    _dateOfBirthController.clear();
                    _passwordController.clear();
                    _confirmationController.clear();
                  }
                }
            ),
            BlocListener<RegisterBloc, RegisterState>(
                listener: (context, state) {
                  Log.state(context, state);
                  _userBloc = context;
                }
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
                //_signUpBusinessText()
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
            child: _field(_nameController, TextInputType.emailAddress, AppIcons.profile, "Nombre", 16, false),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            child: _field(_emailController, TextInputType.emailAddress, AppIcons.email, "Correo electrónico", 100, false),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            child: _field(_dateOfBirthController, TextInputType.emailAddress, AppIcons.calendar, "Fecha de nacimiento", 16, false),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            child: _field(_passwordController, TextInputType.visiblePassword, AppIcons.password, "Contraseña", 16, true),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            child: _field(_confirmationController, TextInputType.visiblePassword, AppIcons.password, "Confirmar contraseña", 16, true),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: _termsCheck(),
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

  Widget _termsCheck() {
    return Row(
      children: [
        Checkbox(
          value: _termsOk,
          activeColor: AppColors.blue,
          onChanged: (newValue) {
            setState(() {
              _termsOk = newValue;
            });
          },
        ),
        Expanded(child: GestureDetector(
          child: RichText(
            text: TextSpan(
                text: "He leído y acepto los ",
                style: TextStyle(fontSize: Dimen.TEXT_SMALL, color: AppColors.grayDark),
                children: <TextSpan>[
                  TextSpan(
                    text: "Términos y Condiciones",
                    style: TextStyle(fontSize: Dimen.TEXT_SMALL,color: AppColors.blue),
                  )
                ]
            ),
          ),
          onTap: _onTermsPressed,
        ))
      ],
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

  Widget _signUpBusinessText() {
    return GestureDetector(
      onTap: _onBusinessPressed,
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text("¿Tienes un negocio? "),
            Text("Regístralo", style: Styles.defaultNormal(AppColors.blue))
          ],
        ),
      ),
    );
  }

}
