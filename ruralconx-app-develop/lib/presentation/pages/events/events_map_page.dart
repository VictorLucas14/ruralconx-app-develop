import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:ruralconx/presentation/bloc/booking/booking_bloc.dart';
import 'package:ruralconx/utils/colors.dart';

/// ----------------------------------------------------------------------------
/// BUILDER
/// ----------------------------------------------------------------------------

class EventsMapPage extends StatefulWidget {
  const EventsMapPage({Key? key}): super(key: key);

  @override
  State<StatefulWidget> createState() => _EventsMapPageState();
}

class _EventsMapPageState extends State<EventsMapPage> {

  final Completer<GoogleMapController> _controller = Completer();
  late CameraPosition _initialPosition;

  BuildContext? _blocContext;

  @override
  void initState() {
    super.initState();
    _initialPosition = const CameraPosition(
      target: LatLng(40.4165, -3.70256),
      zoom: 10,
    );
  }

/// ----------------------------------------------------------------------------
/// LISTENER
/// ----------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          //BlocProvider(create: (context) => BookingBloc()..add(const LoadSuggestions()))
        ],
        child: BlocListener<BookingBloc, BookingState>(
          listener: (context, state) {
            _blocContext = context;
          },
          child: _screen(),
        ));
  }

/// ----------------------------------------------------------------------------
/// VIEW
/// ----------------------------------------------------------------------------

  Widget _screen() {
    return Scaffold(
      body: Stack(
        children: [
          _map()
        ],
      ),
    );
  }

  Widget _map() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.grayLight,
        borderRadius: BorderRadius.all(Radius.circular(20)),
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.all(Radius.circular(20)),
        child: GoogleMap(
          mapType: MapType.normal,
          initialCameraPosition: _initialPosition,
          mapToolbarEnabled: false,
          zoomControlsEnabled: false,
          zoomGesturesEnabled: false,
          scrollGesturesEnabled: false,
          rotateGesturesEnabled: false,
          myLocationEnabled: true,
          myLocationButtonEnabled: false,
          tiltGesturesEnabled: false,
          onMapCreated: (GoogleMapController controller) {
            _controller.complete(controller);
            _setMapStyle(controller);
          },
          //onTap: (position) => _onMapPressed(),
        ),
      ),
    );
  }

  void _setMapStyle(GoogleMapController controller) async {
    String value = await DefaultAssetBundle.of(context).loadString('assets/maps/map_clean.json');
    controller.setMapStyle(value);
  }

}
