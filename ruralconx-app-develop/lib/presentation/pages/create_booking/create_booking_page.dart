import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ruralconx/domain/entities/space.dart';
import 'package:ruralconx/domain/entities/discount.dart';
import 'package:ruralconx/domain/entities/seat.dart';
import 'package:ruralconx/presentation/bloc/booking/booking_bloc.dart';
import 'package:ruralconx/presentation/pages/calendar/calendar_page.dart';
import 'package:ruralconx/presentation/pages/services/services_screen.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/dimen.dart';
import 'package:ruralconx/utils/icons.dart';
import 'package:ruralconx/utils/log.dart';
import 'package:ruralconx/widgets/buttons/rounded_button.dart';
import 'package:ruralconx/widgets/image_viewer.dart';
import 'package:ruralconx/widgets/items/seat_item.dart';

/// ----------------------------------------------------------------------------
/// BUILDER
/// ----------------------------------------------------------------------------

class CreateBookingPage extends StatefulWidget {

  final Space? space;
  final DateTime? date;

  const CreateBookingPage({Key? key, this.space, this.date}): super(key: key);

  @override
  State<StatefulWidget> createState() => _CreateBookingPageState();
}

class _CreateBookingPageState extends State<CreateBookingPage> {

  late BuildContext _blocContext;
  List<Seat>? _seats = [];
  int? _selectedSeat;
  Discount? _price;
  bool _showScreenLoader = false, _showButtonLoader = false;

  void _onBackPressed() {
    Navigator.pop(context);
  }

  void _onSeatPressed(int index) async {
    _selectedSeat = index;
    Seat seat = _seats![index];

    var result = await (Navigator.push(
      context,
      CupertinoPageRoute(
          builder: (context) =>  CalendarPage(
            space: widget.space,
            seat: seat,
          )),
    ));

    List<DateTime>? selectedDays = (result["selectedDays"] as List?) as List<DateTime>?;
    Discount? discount = result["discount"] as Discount?;

    if (selectedDays != null) {
      setState(() {
        seat.selectedDays = selectedDays;
      });
    }
    if (discount != null) {
      setState(() {
        seat.discount = discount.value;
        _price = discount;
      });
    }
  }

  void _onOkPressed() async {
    if (_selectedSeat == null) {
      Log.info("Selecciona un sitio");
      return;
    }
    if (_seats![_selectedSeat!].occupiedDays!.isNotEmpty) {
      Log.info("Hay días no disponibles, ¿deseas continuar sin ellos?");
      _showAlertDialog();
      return;
    }
    _blocContext.read<BookingBloc>().add(CheckSeats(spaceId: widget.space!.id, seats: _seats, ignoreOccupied: false));
  }

  void _showAlertDialog() {
    // set up the buttons
    Widget cancelButton = TextButton(
      child: Text("Cancel"),
      onPressed:  () {
        Navigator.pop(context);
      },
    );
    Widget continueButton = TextButton(
      child: Text("Continue"),
      onPressed:  () {
        Navigator.pop(context);
        _blocContext.read<BookingBloc>().add(CheckSeats(spaceId: widget.space!.id, seats: _seats, ignoreOccupied: true));
      },
    );

    // set up the AlertDialog
    AlertDialog alert = AlertDialog(
      title: Text("Atención"),
      content: Text("Tienes días seleccionados que no se pueden reservar, ¿deseas continuar sin ellos?"),
      actions: [
        cancelButton,
        continueButton,
      ],
    );

    // show the dialog
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }


/// ----------------------------------------------------------------------------
/// LISTENER
/// ----------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => BookingBloc()..add(GetSeats(spaceId: widget.space!.id)))
        ],
        child: BlocListener<BookingBloc, BookingState>(listener: (context, state) {
          Log.state(context, state);
          _blocContext = context;

          /// GET SEATS
          if (state is GetSeatsLoading) {
            setState(() {
              _showScreenLoader = true;
            });
          }
          else if (state is GetSeatsFailure) {
            setState(() {
              _showScreenLoader = false;
            });
          }
          else if (state is GetSeatsSuccess) {
            setState(() {
              _seats = state.seats;
              _showScreenLoader = false;
            });
          }

          /// CHECK SEATS
          else if (state is CheckSeatsLoading) {
            setState(() {
              _showButtonLoader = true;
            });
          }
          else if (state is CheckSeatsFailure) {
            setState(() {
              _showButtonLoader = false;
              for (Seat seat in _seats!) {
                Log.info(seat);
                if (state.seat!.id == seat.id) {
                  seat.occupiedDays = state.seat!.occupiedDays;
                  break;
                }
              }
            });
          }
          else if (state is CheckSeatsSuccess) {
            _blocContext.read<BookingBloc>().add(ReserveSeats(spaceId: widget.space, seats: _seats));
          }

          /// RESERVE SEATS
          else if (state is ReserveSeatsLoading) {
            setState(() {
              _showButtonLoader = true;
            });
          }
          else if (state is ReserveSeatsFailure) {
            setState(() {
              _showButtonLoader = false;
            });
          }
          else if (state is ReserveSeatsSuccess) {
            setState(() {
              _showButtonLoader = false;
            });
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) =>  ServicesScreen(
                    space: widget.space,
                    bookings: state.bookings,
                    discount: _price,
                  )),
            );
          }
        },
          child: _screen(),
        ));
  }

/// ----------------------------------------------------------------------------
/// VIEW
/// ----------------------------------------------------------------------------

  Widget _screen() {
    return Scaffold(
      appBar: _appBar() as PreferredSizeWidget?,
      backgroundColor: AppColors.white,
      body: SizedBox(
        height: double.infinity,
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                children: [
                  _spaceInfo(),
                  const SizedBox(height: 20),
                  _line(),
                  const SizedBox(height: 20),
                  _showScreenLoader? _screenLoader(): _list()
                ],
              ),
            ),
            _showButtonLoader? _buttonLoader(): _button()
          ],
        ),
      ),
    );
  }
  
  Widget _screenLoader() {
    return const Padding(
      padding: EdgeInsets.only(top: 30),
      child: CircularProgressIndicator(),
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
          "Tipo de reserva",
          style: TextStyle(color: AppColors.black),
        ));
  }

  Widget _spaceInfo() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 0, 0),
      child: Row(
        children: [
          ImageViewer(path: widget.space!.images!.first, width: 75, height: 75, radius: 40, fit: BoxFit.fill),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.space!.name!, style: const TextStyle(color: AppColors.black, fontSize: Dimen.TEXT_LARGE, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Text("${widget.space!.city}, ${widget.space!.country}"),
            ],
          )
        ],
      ),
    );
  }

  Widget _line() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        height: 1,
        width: double.infinity,
        color: AppColors.grayLight,
      ),
    );
  }

  Widget _list() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 70),
      child: ListView.builder(
          shrinkWrap: true,
          scrollDirection: Axis.vertical,
          physics: const BouncingScrollPhysics(),
          itemCount: _seats!.length,
          itemBuilder: (context, index) {
            return SeatItem(
              seat: _seats![index],
              onPressed: () => _onSeatPressed(index),
            );
          }),
    );
  }

  Widget _buttonLoader() {
    return const Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: EdgeInsets.only(bottom: 15),
        child: CircularProgressIndicator(),
      ),
    );
  }

  Widget _button() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: SizedBox(
          width: double.infinity,
          child: RoundedButton(
            text: "Aceptar",
            color: AppColors.blue,
            onPressed: _onOkPressed,
          ),
        ),
      ),
    );
  }

}
