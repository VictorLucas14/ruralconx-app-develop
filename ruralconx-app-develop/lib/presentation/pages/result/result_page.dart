import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ruralconx/presentation/bloc/cart/cart_bloc.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/icons.dart';
import 'package:ruralconx/utils/styles.dart';
import 'package:ruralconx/widgets/buttons/rounded_button.dart';

/// ----------------------------------------------------------------------------
/// BUILDER
/// ----------------------------------------------------------------------------

class ResultPage extends StatefulWidget {

  const ResultPage({Key? key}): super(key: key);

  @override
  State<StatefulWidget> createState() => _ResultPageState();

}

class _ResultPageState extends State<ResultPage> {

  BuildContext? _blocContext;

  @override
  void initState() {
    super.initState();
  }

  void _onBackPressed() {
    Navigator.pop(context);
  }

  void _onFinishPressed() {
    Navigator.pop(context);
    Navigator.pop(context);
    Navigator.pop(context);
    Navigator.pop(context);
    Navigator.pop(context);
  }

/// ----------------------------------------------------------------------------
/// LISTENER
/// ----------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CartBloc(),
      child: BlocListener<CartBloc, CartState>(
        listener: (context, state) {
          _blocContext = context;
        },
        child: _screen(),
      ),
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
          const SizedBox(height: 50),
          Column(
            children: [
              const Icon(AppIcons.check, color: AppColors.greenDark, size: 100),
              const SizedBox(height: 10),
              Text("Compra realizada", style: Styles.defaultLarge(AppColors.greenDark)),
              //Text(""),
            ],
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
          "Estado de la compra",
          style: TextStyle(color: AppColors.black),
        ));
  }

  Widget _button() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      child: SizedBox(
        width: double.infinity,
        child: RoundedButton(
          text: "Terminar",
          color: AppColors.blue,
          onPressed: _onFinishPressed,
        ),
      ),
    );
  }

}