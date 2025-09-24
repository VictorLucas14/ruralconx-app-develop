import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ruralconx/domain/entities/booking.dart';
import 'package:ruralconx/presentation/bloc/booking/booking_bloc.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/mock.dart';
import 'package:ruralconx/utils/parser.dart';
import 'package:ruralconx/utils/session.dart';
import 'package:ruralconx/widgets/items/booking_item.dart';

/// ----------------------------------------------------------------------------
/// BUILDER
/// ----------------------------------------------------------------------------

class MyBookingsPage extends StatefulWidget {
  const MyBookingsPage({Key? key}): super(key: key);

  @override
  State<StatefulWidget> createState() => _MyBookingsPageState();
}

class _MyBookingsPageState extends State<MyBookingsPage> with SingleTickerProviderStateMixin {

  BuildContext? _bookingBloc;
  late List<Booking> _activeBookings;
  late List<Booking> _previousBookings;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _activeBookings = Mock.getMyBookings();
    _previousBookings = Mock.getMyPreviousBookings();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
  }

/// ----------------------------------------------------------------------------
/// LISTENER
/// ----------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => BookingBloc()..add(GetBookings(userId: Session.profile.id)))
        ],
        child: BlocListener<BookingBloc, BookingState>(
          listener: (context, state) {
            _bookingBloc = context;

            /// GET USER BOOKING
            if (state is GetBookingsLoading) {

            }
            else if (state is GetBookingsFailure) {

            }
            else if (state is GetBookingsSuccess) {
              setState(() {
                _activeBookings = state.bookings;
              });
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
      backgroundColor: AppColors.white,
      appBar: AppBar(
        toolbarHeight: 0,
          backgroundColor: AppColors.white,
          bottom: TabBar.secondary(
          controller: _tabController,
          indicatorColor: AppColors.blue,
          indicatorWeight: 2,
          indicatorSize: TabBarIndicatorSize.label,
          unselectedLabelColor: AppColors.grayDark,
          dividerColor: AppColors.transparent,
          splashFactory: NoSplash.splashFactory,
          tabs: [
            Tab(text: "Reservas activas"),
            Tab(text: "Reservas pasadas"),
          ]
      )),
        body: TabBarView(
          controller: _tabController,
          children: [
            _list(_activeBookings),
            _list(_previousBookings),
          ],
        ),
    );
  }

  Widget _list(List<Booking> items) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: ListView.builder(
        shrinkWrap: true,
        physics: const BouncingScrollPhysics(),
        itemCount: items.length,
        itemBuilder: (context, index) {
          bool _showMonth = false;
          if (index == 0) {
            _showMonth = true;
          }
          else if (index > 0) {
            _showMonth = Parser.getDateTime(items[index].reservationDate!).month != Parser.getDateTime(items[index-1].reservationDate!).month;
          }
          return BookingItem(
            booking: items[index],
            showMonth: _showMonth,
          );
        },
      ),
    );
  }

}
