part of 'map_bloc.dart';

abstract class MapEvent extends Equatable {
  const MapEvent();

  @override
  List<Object> get props => [];
}

class GetNearbySpaces extends MapEvent {

  const GetNearbySpaces();

  @override
  List<Object> get props => [];
}
