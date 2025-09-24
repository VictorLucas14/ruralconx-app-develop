import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ruralconx/domain/entities/booking.dart';
import 'package:ruralconx/domain/entities/space.dart';
import 'package:ruralconx/domain/entities/discount.dart';
import 'package:ruralconx/domain/entities/seat.dart';
import 'package:ruralconx/presentation/bloc/calendar/calendar_bloc.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/icons.dart';
import 'package:ruralconx/utils/log.dart';
import 'package:ruralconx/utils/parser.dart';
import 'package:ruralconx/utils/styles.dart';
import 'package:ruralconx/widgets/advisor.dart';
import 'package:ruralconx/widgets/buttons/rounded_button.dart';
import 'package:table_calendar/table_calendar.dart';

/// ----------------------------------------------------------------------------
/// BUILDER
/// ----------------------------------------------------------------------------

class CalendarPage extends StatefulWidget {

  final Space? space;
  final Seat seat;

  const CalendarPage({
    Key? key,
    required this.space,
    required this.seat,
  }) : super(key: key);

  @override
  State<StatefulWidget> createState() => _CalendarPageState();

}

class _CalendarPageState extends State<CalendarPage> {

  final DateTime _now = DateTime.now();
  DateTime? _selectedDay;
  List<DateTime>? _selectedDays = [];
  Discount? _currentDiscount;

  String _calendarText = "";
  String? _discountMessage = "";
  String? _adviceMessage = "";

  late BuildContext _blocContext;

  @override
  void initState() {
    super.initState();
    _selectedDay = _now;
    _selectedDays!.addAll(widget.seat.selectedDays!);
    _updateMonth(_selectedDay);
  }

  void _onBackPressed() {
    Navigator.pop(context, {"selectedDays": null, "discount": null});
  }

  void _updateMonth(DateTime? date) {
    setState(() {
      _calendarText = Parser.getMonth(date!.month);
      if (date.month == _now.month) {
        _selectedDay = _now;
      } else {
        _selectedDay = date;
      }
    });
  }

  void _onDaySelected(selectedDay, focusedDay) {
    _blocContext.read<CalendarBloc>().add(SelectDate(day: selectedDay, discounts: widget.space!.discounts));
  }

  void _onOkPressed() {
    _selectedDays!.sort((a, b) => a!.compareTo(b!));
    Navigator.pop(context, {"selectedDays": _selectedDays, "discount": _currentDiscount});
  }

/// ----------------------------------------------------------------------------
/// LISTENER
/// ----------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => CalendarBloc()..add(Init(selectedDays: _selectedDays)))
        ],
        child: BlocListener<CalendarBloc, CalendarState>(listener: (context, state) {
          Log.state(context, state);
          _blocContext = context;

          if (state is OnDateSelected) {
            setState(() {
              _selectedDays = state.selectedDays;
              _currentDiscount = state.currentDiscount;
              _discountMessage = state.discountMessage;
              _adviceMessage = state.adviseMessage;
            });
          }
        },
          child: Scaffold(
            appBar: _appBar() as PreferredSizeWidget?,
            body: _screen(),
          ),
        ));
  }

/// ----------------------------------------------------------------------------
/// VIEW
/// ----------------------------------------------------------------------------

  Widget _appBar() {
    return AppBar(
        elevation: 0,
        backgroundColor: AppColors.transparent,
        leading: IconButton(
            icon: const Icon(AppIcons.back, color: AppColors.black),
            onPressed: _onBackPressed),
        title: const Text(
          "Selecciona los días",
          style: TextStyle(color: AppColors.black),
        ));
  }

  Widget _screen() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              Stack(
                children: [
                  _calendarButton(),
                  _daysOfWeek(),
                  _calendar(),
                ],
              ),
              const SizedBox(height: 20),
              Visibility(
                visible: _discountMessage!.isNotEmpty,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
                  child: Advisor(text: _discountMessage, icon: AppIcons.check, backgroundColor: AppColors.green),
                ),
              ),
              Visibility(
                visible: _adviceMessage!.isNotEmpty,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
                  child: Advisor(text: _adviceMessage, backgroundColor: AppColors.yellow),
                ),
              )
            ],
          ),
          _button()
        ],
      ),
    );
  }

  Widget _calendarButton() {
    return Positioned(
      top: 15,
      left: 0,
      right: 0,
      child: Center(child: Text(_calendarText, style: Styles.defaultNormalBold(AppColors.black))),
    );
  }

  Widget _daysOfWeek() {
    return Positioned(
      top: 50,
      left: 0,
      right: 0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: const [
          SizedBox(child: Center(child: Text("Mon"))),
          SizedBox(child: Center(child: Text("Tue"))),
          SizedBox(child: Center(child: Text("Wed"))),
          SizedBox(child: Center(child: Text("Thu"))),
          SizedBox(child: Center(child: Text("Fri"))),
          SizedBox(child: Center(child: Text("Sat"))),
          SizedBox(child: Center(child: Text("Sun"))),
        ],
      ),
    );
  }

  Widget _calendar() {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: TableCalendar<Booking>(
        firstDay: DateTime.now(),
        lastDay: DateTime.now().add(const Duration(days: 365)),
        focusedDay: _selectedDay!,
        calendarFormat: CalendarFormat.month,
        startingDayOfWeek: StartingDayOfWeek.monday,
        availableCalendarFormats: const {CalendarFormat.month: 'Month'},
        headerVisible: true,
        daysOfWeekVisible: false,
        headerStyle: const HeaderStyle(
            titleCentered: true,
            headerPadding: EdgeInsets.only(bottom: 40),
            leftChevronPadding: EdgeInsets.zero,
            rightChevronPadding: EdgeInsets.zero,
            titleTextStyle: TextStyle(color: AppColors.transparent)
        ),
        selectedDayPredicate: (day) {
          return _selectedDays!.contains(day);
        },
        onDaySelected: (selectedDay, focusedDay) {
          _onDaySelected(selectedDay, focusedDay);
        },
        onPageChanged: (focusedDay) {
          _updateMonth(focusedDay);
        },
        calendarStyle: const CalendarStyle(
            todayDecoration: BoxDecoration(
              color: AppColors.grayLight,
              shape: BoxShape.circle,
            ),
            selectedDecoration: BoxDecoration(
              color: AppColors.blue,
              shape: BoxShape.circle,
            ),
            markerDecoration: BoxDecoration(
              color: AppColors.green,
              shape: BoxShape.circle,
            )),
        //TODO: eventLoader: _getEventsForDay
      ),
    );
  }

  Widget _button() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: SizedBox(
        width: double.infinity,
        child: RoundedButton(
          text: "Aceptar",
          color: AppColors.blue,
          onPressed: _onOkPressed,
        ),
      ),
    );
  }

}