import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ruralconx/presentation/bloc/booking/booking_bloc.dart';
import 'package:ruralconx/presentation/pages/profile/my_bookings_page.dart';
import 'package:ruralconx/presentation/pages/settings/settings_page.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/dimen.dart';
import 'package:ruralconx/utils/icons.dart';
import 'package:ruralconx/utils/session.dart';
import 'package:ruralconx/widgets/image_viewer.dart';

/// ----------------------------------------------------------------------------
/// BUILDER
/// ----------------------------------------------------------------------------

class ProfilePage extends StatefulWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {

  @override
  void initState() {
    super.initState();
  }

  void _onSettingsPressed() {
    Navigator.push(
      context,
      MaterialPageRoute(
          builder: (context) => SettingsPage()),
    );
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
            _image(),
            const SizedBox(height: 20),
            _name(),
            const SizedBox(height: 20),
            Expanded(child: MyBookingsPage()),
          ],
        ),
      ),
    );
  }

  Widget _image() {
    return const ImageViewer(
      path: 'https://crufts.org.uk/media/gdmknqhg/carousel_2-900x600.png',
      width: 120.0,
      height: 120.0,
      radius: 60,
      fit: BoxFit.cover,
    );
  }

  Widget _name() {
    return Column(
      children: [
        Text(Session.profile.name!,
            style: const TextStyle(fontSize: Dimen.TEXT_LARGE)),
        const SizedBox(height: 5),
        Text(Session.profile.email!,
            style: const TextStyle(
                fontSize: Dimen.TEXT_SMALL, color: AppColors.grayDark)),
      ],
    );
  }
}
