import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:ruralconx/presentation/pages/navigation/navigation_page.dart';
import 'package:ruralconx/utils/colors.dart';

class StripePage extends StatefulWidget {

  const StripePage({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _StripePageState();
}

class _StripePageState extends State<StripePage> {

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
    Navigator.push(
      context,
      MaterialPageRoute(
          builder: (context) => const NavigationPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _form(),
          ElevatedButton(
              onPressed: () {},
              child: Text('Pay')
          )
        ],
      ),
    );
  }

  Widget _form() {
    return CardFormField(
      controller: CardFormEditController(),
    );
  }

}
