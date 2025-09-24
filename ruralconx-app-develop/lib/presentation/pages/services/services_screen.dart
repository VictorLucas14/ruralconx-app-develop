import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ruralconx/domain/entities/booking.dart';
import 'package:ruralconx/domain/entities/discount.dart';
import 'package:ruralconx/domain/entities/service.dart';
import 'package:ruralconx/domain/entities/space.dart';
import 'package:ruralconx/presentation/bloc/services/services_bloc.dart';
import 'package:ruralconx/presentation/pages/cart/cart_page.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/icons.dart';
import 'package:ruralconx/utils/log.dart';
import 'package:ruralconx/widgets/dialogs/service_dialog.dart';
import 'package:ruralconx/widgets/items/service_item.dart';

/// ----------------------------------------------------------------------------
/// BUILDER
/// ----------------------------------------------------------------------------

class ServicesScreen extends StatefulWidget {

  final Space? space;
  final Discount? discount;
  final List<Booking>? bookings;

  const ServicesScreen({Key? key, this.space, this.discount, this.bookings}): super(key: key);

  @override
  State<StatefulWidget> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {

  BuildContext? _blocContext;
  List<Service>? _services = [];

  @override
  void initState() {
    super.initState();
    _services = [];
  }

  void _onBackPressed() {
    Navigator.pop(context);
  }

  void _onServicePressed(Service offer) async {
    showModalBottomSheet<int>(
      backgroundColor: Colors.transparent,
      context: context,
      builder: (context) {
        return ServiceDialog(
          service: offer,
          onAmountUpdated: (newAmount) {
            setState(() {
              offer.amount = newAmount;
            });
          },
        );
      },
    );
  }

  void _onContinuePressed() {
    List<Service> selectedServices = [];
    for (Service offer in _services!) {
      if (offer.amount! > 0) {
        selectedServices.add(offer);
      }
    }

    Navigator.push(
      context,
      MaterialPageRoute(
          builder: (context) => CartPage(
            space: widget.space,
            bookings: widget.bookings,
            discount: widget.discount,
            services: selectedServices,
          )),
    );
  }


/// ----------------------------------------------------------------------------
/// LISTENER
/// ----------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => ServicesBloc()..add(GetServices(spaceId: widget.space!.id)))
        ],
        child: BlocListener<ServicesBloc, ServicesState>(listener: (context, state) {
          Log.state(context, state);
          _blocContext = context;

          if (state is GetServicesLoading) {

          }
          else if (state is GetServicesFailure) {

          }
          else if (state is GetServicesSuccess) {
            setState(() {
              _services = state.services;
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
      appBar: _appBar() as PreferredSizeWidget?,
      backgroundColor: AppColors.white,
      body: _list(),
      floatingActionButton: FloatingActionButton(
          onPressed: _onContinuePressed,
          elevation: 0,
          backgroundColor: AppColors.blue,
          child: const Icon(AppIcons.arrow_right)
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
          "Available services",
          style: TextStyle(color: AppColors.black),
        ));
  }

  Widget _list() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: GridView.count(
          primary: true,
          shrinkWrap: false,
          scrollDirection: Axis.vertical,
          crossAxisCount: 2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 0.69,
          children: List.generate(_services!.length, (index) {
            return ServiceItem(service: _services![index], onPressed: () => _onServicePressed(_services![index]));
          })
      ),
    );
  }

}
