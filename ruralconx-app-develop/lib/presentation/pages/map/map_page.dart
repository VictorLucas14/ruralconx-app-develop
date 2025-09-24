import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:ruralconx/domain/entities/space.dart';
import 'package:ruralconx/presentation/bloc/map/map_bloc.dart';
import 'package:ruralconx/presentation/pages/map/filter_page.dart';
import 'package:ruralconx/presentation/pages/space/space_page.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/icons.dart';
import 'package:ruralconx/utils/log.dart';

/// ----------------------------------------------------------------------------
/// BUILDER
/// ----------------------------------------------------------------------------

class MapPage extends StatefulWidget {
  const MapPage({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {

  BuildContext? _blocContext;
  bool _isLoading = false;
  List<Space>? _spaces;

  // Map
  final Completer<GoogleMapController> _controller = Completer();
  late CameraPosition _initialPosition;
  late Set<Marker> _markers;

  // Search bar
  final TextEditingController _searchController = TextEditingController();

  // Filter
  final GlobalKey<FilterPageState> _filterState = GlobalKey<FilterPageState>();
  bool _isFilterOpen = false;

  @override
  void initState() {
    super.initState();
    _markers = {};
    _initialPosition = const CameraPosition(
      target: LatLng(40.4165, -3.70256),
      zoom: 10,
    );
    _searchController.text = "Madrid";
  }

  void _refreshMarkers() {
    _markers = {};
    for (var space in _spaces!) {
      _markers.add(
          Marker(
            markerId: MarkerId(space.id.toString()),
            //icon: _planIcon,
            position: LatLng(space.location!.latitude, space.location!.longitude),
            onTap: () => _onSpacePressed(space),
          ));
    }
  }

  void _onSpacePressed(Space space) {
    Navigator.push(context,
      MaterialPageRoute(builder: (context) => SpacePage(spaces: space)),
    );
  }

  void _onFilterPressed() {
    if (_isFilterOpen) {
      _filterState.currentState!.close();
    }
    else {
      _filterState.currentState!.open();
    }
    setState(() {
      _isFilterOpen = !_isFilterOpen;
    });
  }

/// ----------------------------------------------------------------------------
/// LISTENER
/// ----------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => MapBloc()..add(const GetNearbySpaces()))
        ],
        child: BlocListener<MapBloc, MapState>(
          listener: (context, state) {
            Log.state(context, state);
            _blocContext = context;

            if (state is GetNearbySpacesLoading) {
              setState(() {
                _isLoading = true;
              });
            } else if (state is GetNearbySpacesFailure) {
              setState(() {
                _isLoading = false;
              });
            } else if (state is GetNearbySpacesSuccess) {
              setState(() {
                _isLoading = false;
                _spaces = state.spaces;
              });
              _refreshMarkers();
            }
          },
            child: Scaffold(
              backgroundColor: AppColors.white,
              body: _body(),
              //TODO: mostrar
              /*floatingActionButton: Padding(
                padding: const EdgeInsets.only(bottom: 60),
                child: FloatingActionButton(
                    onPressed: _onFilterPressed,
                    elevation: 0,
                    backgroundColor: AppColors.blue,
                    child: Icon(_isFilterOpen? AppIcons.check: AppIcons.filter, color: AppColors.white)),
              ),*/
            )));
  }

/// ----------------------------------------------------------------------------
/// VIEW
/// ----------------------------------------------------------------------------

  Widget _body() {
    return Stack(
      children: [
        _map(),
        //_searchBar(), //TODO: mostrar
        //FilterPage(key: _filterState), // TODO: mostrar
      ],
    );
  }

  Widget _searchBar() {
    return SafeArea(
      child: Container(
        margin: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25.0),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4.0,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: TextField(
          controller: _searchController,
          decoration: InputDecoration(
            border: InputBorder.none,
            prefixIcon: const Icon(AppIcons.search, color: AppColors.blue),
            suffixIcon: IconButton(
              icon: const Icon(AppIcons.close, color: AppColors.blue),
              onPressed: () {
                _searchController.clear();
              },
            ),
            hintText: 'Search by location',
            hintStyle: const TextStyle(
              color: AppColors.gray,
              height: 1.35
            ),
          ),
        ),
      ),
    );
  }

  Widget _map() {
    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: GoogleMap(
        mapType: MapType.normal,
        initialCameraPosition: _initialPosition,
        mapToolbarEnabled: false,
        zoomControlsEnabled: false,
        zoomGesturesEnabled: true,
        scrollGesturesEnabled: true,
        rotateGesturesEnabled: false,
        myLocationEnabled: true,
        myLocationButtonEnabled: false,
        tiltGesturesEnabled: false,
        padding: const EdgeInsets.only(left: 10, bottom: 90),
        onMapCreated: (GoogleMapController controller) {
          _controller.complete(controller);
          _setMapStyle(controller);
        },
        markers: _markers,
        //onTap: (position) => _onMapPressed(),
      ),
    );
  }

  Widget _loader() {
    return const Padding(
      padding: EdgeInsets.only(top: 40),
      child: CircularProgressIndicator(color: AppColors.blue),
    );
  }

  Widget _emptyMessage() {
    return const Padding(
      padding: EdgeInsets.only(top: 40),
      child: Text("No hay reservas este mes"),
    );
  }

  void _setMapStyle(GoogleMapController controller) async {
    String value = await DefaultAssetBundle.of(context).loadString('assets/maps/map_clean.json');
    controller.setMapStyle(value);
  }

}
