import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ruralconx/presentation/bloc/booking/booking_bloc.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/icons.dart';
import 'package:ruralconx/utils/session.dart';
import 'package:ruralconx/widgets/buttons/long_button.dart';

/// ----------------------------------------------------------------------------
/// BUILDER
/// ----------------------------------------------------------------------------

class SettingsPage extends StatefulWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {

  @override
  void initState() {
    super.initState();
  }

  void _onSettingsPressed() {

  }

  /// ----------------------------------------------------------------------------
  /// LISTENER
  /// ----------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider(
              create: (context) =>
                  BookingBloc()..add(GetBookings(userId: Session.profile.id)))
        ],
        child: BlocListener<BookingBloc, BookingState>(
          listener: (context, state) {},
          child: _screen(),
        ));
  }

  /// ----------------------------------------------------------------------------
  /// VIEW
  /// ----------------------------------------------------------------------------

  Widget _screen() {
    return Scaffold(
      appBar: AppBar(
        title: Text('Ajustes'),
        backgroundColor: AppColors.white,
        actions: [
          IconButton(
            icon: Icon(AppIcons.settings),
            onPressed: _onSettingsPressed,
          ),
        ],
      ),
      body: Container(
        width: double.infinity,
        color: AppColors.white,
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            LongButton(
                primaryColor: AppColors.white,
                secondaryColor: AppColors.black,
                stroke: 1,
                onPressed: () {},
                text: "Editar perfil"),
            const SizedBox(height: 20),
            LongButton(
                primaryColor: AppColors.white,
                secondaryColor: AppColors.black,
                stroke: 1,
                onPressed: () {},
                text: "Métodos de pago"),
            const SizedBox(height: 20),
            LongButton(
                primaryColor: AppColors.white,
                secondaryColor: AppColors.black,
                stroke: 1,
                onPressed: () {},
                text: "Privacidad"),
            const SizedBox(height: 20),
            LongButton(
                primaryColor: AppColors.white,
                secondaryColor: AppColors.black,
                stroke: 1,
                onPressed: () {},
                text: "Ayuda"),
            const SizedBox(height: 20),
            LongButton(
                primaryColor: AppColors.white,
                secondaryColor: AppColors.black,
                stroke: 1,
                onPressed: () {},
                text: "Legal"),
            const SizedBox(height: 20),
            LongButton(
                primaryColor: AppColors.white,
                secondaryColor: AppColors.red,
                stroke: 1,
                onPressed: () {},
                text: "Cerrar sesión"),
          ],
        ),
      ),
    );
  }

}
