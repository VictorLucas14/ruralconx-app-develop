part of 'map_bloc.dart';

abstract class MapState extends Equatable {

  const MapState();

  @override
  List<Object?> get props => [];
}

/// GET NEARBY SPACES

class GetNearbySpacesLoading extends MapState { }

class GetNearbySpacesFailure extends MapState { }

class GetNearbySpacesSuccess extends MapState {

  final List<Space>? spaces;

  const GetNearbySpacesSuccess({this.spaces});

  @override
  List<Object?> get props => [spaces];
}
