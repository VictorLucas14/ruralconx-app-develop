import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:ruralconx/domain/entities/event.dart';
import 'package:ruralconx/domain/entities/suggestion.dart';
import 'package:ruralconx/presentation/bloc/events/event_bloc.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/dimen.dart';
import 'package:ruralconx/utils/log.dart';
import 'package:ruralconx/widgets/horizontal_events.dart';
import 'package:ruralconx/presentation/pages/events/event_item.dart';
import 'event_page.dart';
import 'events_map_page.dart';
import 'package:ruralconx/widgets/search_bar.dart' as ruralconx;

/// ----------------------------------------------------------------------------
/// BUILDER
/// ----------------------------------------------------------------------------

class EventsPage extends StatefulWidget {

  const EventsPage({Key? key}): super(key: key);

  @override
  State<StatefulWidget> createState() => _EventsPageState();
}

class _EventsPageState extends State<EventsPage> {

  final TextEditingController _searchController = TextEditingController();
  final Completer<GoogleMapController> _controller = Completer();
  late CameraPosition _initialPosition;

  List<Suggestion> suggestions = [];
  List<Event>? _events = [];
  BuildContext? _blocContext;

  @override
  void initState() {
    super.initState();
    _initialPosition = const CameraPosition(
      target: LatLng(40.4165, -3.70256),
      zoom: 10,
    );
  }

  void _onMapPressed() {
    Navigator.push(
      context,
      MaterialPageRoute(
          builder: (context) => const EventsMapPage()
      ),
    );
  }

  void _onEventPressed(Event event) {
    Navigator.push(
      context,
      MaterialPageRoute(
          builder: (context) => EventPage(event: event)
      ),
    );
  }

/// ----------------------------------------------------------------------------
/// LISTENER
/// ----------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => EventBloc()..add(const GetAllEvents()))
        ],
        child: BlocListener<EventBloc, EventState>(
          listener: (context, state) {
            _blocContext = context;
            Log.state(context, state);

            if (state is GetAllEventsLoading) {

            } else if (state is GetAllEventsFailure) {

            } else if (state is GetAllEventsSuccess) {
              setState(() {
                _events = state.events;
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
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _searchBar(),
          //_filters(),
          const SizedBox(height: 20),
          _list()
        ],
      ),
    );
  }

  Widget _appBar() {
    return AppBar(
        elevation: 0,
        backgroundColor: AppColors.white,
        title: const Text(
          "Eventos",
          style: TextStyle(color: AppColors.black),
        ));
  }

  Widget _searchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: LayoutBuilder(
        builder: (context, constraints) {
          double maxWidth = constraints.maxWidth > 750 ? 750 : constraints.maxWidth;
          return Center(
            child: SizedBox(
              width: maxWidth,
              child: ruralconx.SearchBar(
                hint: 'Busca un evento...',
                controller: _searchController,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _filters() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          _filterButton(
              "Empiezan pronto",
              const BorderRadius.only(
                  topLeft: Radius.circular(20), topRight: Radius.circular(20)),
              null),
          const SizedBox(height: 5),
          Row(
            children: [
              Expanded(
                  child: _filterButton(
                      "Esta semana",
                      const BorderRadius.only(bottomLeft: Radius.circular(20)),
                      null)),
              const SizedBox(width: 5),
              Expanded(
                  child: _filterButton(
                      "La próxima semana",
                      const BorderRadius.only(bottomRight: Radius.circular(20)),
                      null))
            ],
          )
        ],
      ),
    );
  }

  Widget _filterButton(String title, BorderRadius borderRadius, Function? onPressed) {
    return GestureDetector(
      onTap: onPressed as void Function()?,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: borderRadius,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.black)
          ),
        ),
      ),
    );
  }

  Widget _list() {
    return Expanded(
      child: ListView.builder(
        physics: const BouncingScrollPhysics(),
        itemCount: _events!.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: EventItem(event: _events![index]),
          );
        },
      ),
    );
  }


}
