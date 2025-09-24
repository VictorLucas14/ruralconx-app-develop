import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ruralconx/presentation/bloc/login/login_bloc.dart';
import 'package:ruralconx/presentation/bloc/login/login_error.dart';
import 'package:ruralconx/presentation/pages/navigation/navigation_page.dart';
import 'package:ruralconx/presentation/pages/register/register_user_page.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/icons.dart';
import 'package:ruralconx/utils/log.dart';
import 'package:ruralconx/utils/styles.dart';
import 'package:ruralconx/utils/toast.dart';
import 'package:ruralconx/widgets/buttons/rounded_button.dart';

/// ----------------------------------------------------------------------------
/// BUILDER
/// ----------------------------------------------------------------------------

class LoginPage extends StatefulWidget {

  const LoginPage({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  late BuildContext _blocContext;
  bool _isLoading = false;
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    _emailController.dispose();
    _passwordController.dispose();
  }

  void _onSignInPressed() {
    _blocContext.read<LoginBloc>().add(SignIn(
      email: _emailController.text,
      password: _passwordController.text
    ));
  }

  void _onSignUpPressed() {
    _emailController.clear();
    _passwordController.clear();
    Navigator.push(
      context,
      MaterialPageRoute(
          builder: (context) => const RegisterUserPage()),
    );
  }

/// ----------------------------------------------------------------------------
/// LISTENER
/// ----------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginBloc()..add(const InitLoginBloc()),
      child: BlocListener<LoginBloc, LoginState>(
        listener: (context, state) {
          Log.state(context, state);
          _blocContext = context;

          /// Sign In
          if (state is SignInLoading) {
            setState(() {
              _isLoading = true;
            });
          } else if (state is SignInFailure) {
            setState(() {
              _isLoading = false;
            });
            switch (state.error) {
              case LoginError.EMPTY_FIELD:
                Toast.warning(context, "Debes rellenar todos los campos");
                break;
              case LoginError.INVALID_EMAIL:
                Toast.warning(context, "El email no es válido");
                break;
              case LoginError.INVALID_PASSWORD:
                Toast.warning(context, "La contraseña no es válida");
                break;
              case LoginError.INVALID_CREDENTIALS:
                Toast.warning(context, "Usuario o contraseña incorrectos");
                break;
              case LoginError.EMAIL_NOT_VERIFIED:
                Toast.warning(context, "El email no se ha verificado");
                break;
              case LoginError.ERROR_API:
                Toast.warning(context, "No se ha podido completar la operacion");
                break;
            }
          } else if (state is SignInSuccess) {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const NavigationPage()),
            );
          }
        },
        child: BlocBuilder<LoginBloc, LoginState>(
          builder: (context, state) {
            return _screen();
          },
        )
      )
    );
  }

/// ----------------------------------------------------------------------------
/// VIEW
/// ----------------------------------------------------------------------------

  Widget _screen() {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Stack(
        children: [
          _background(),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _title(),
              _form(),
              _bottomMargin()
            ],
          ),
          _signUpText()
        ],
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
    return SizedBox(
      height: 145,
      child: Column(
        children: [
          const Icon(AppIcons.house, size: 75, color: AppColors.white,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Rural", style: Styles.defaultGiganticBold(AppColors.white)),
              Text("Con", style: Styles.defaultGiganticBold(AppColors.white)),
              Text("X", style: Styles.defaultGiganticBold(AppColors.white)),
            ]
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
            child: _field(_emailController, TextInputType.emailAddress, AppIcons.email, "Correo electrónico", 100, false),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            child: _field(_passwordController, TextInputType.visiblePassword, AppIcons.password, "Contraseña", 16, true),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            child: const Text("¿Contraseña olvidada?"),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            child: SizedBox(
              width: double.infinity,
              child: RoundedButton(
                text: "Iniciar sesión",
                color: AppColors.blue,
                onPressed: _onSignInPressed,
              ),
            ),
          )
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

  Widget _bottomMargin() {
    return const SizedBox(
      height: 145,
    );
  }

  Widget _signUpText() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: GestureDetector(
        onTap: _onSignUpPressed,
        child: Padding(
          padding: const EdgeInsets.all(40),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text("¿No tienes una cuenta? "),
              Text("Registrate", style: Styles.defaultNormal(AppColors.blue))
            ],
          ),
        ),
      ),
    );
  }

}
