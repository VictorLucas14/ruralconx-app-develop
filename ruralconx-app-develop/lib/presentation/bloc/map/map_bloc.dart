import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ruralconx/domain/entities/space.dart';
import 'package:ruralconx/domain/usecases/map/get_nearby_spaces_usecase.dart';
import 'package:ruralconx/utils/log.dart';

part 'map_event.dart';
part 'map_state.dart';

class MapBloc extends Bloc<MapEvent, MapState> {

  final GetNearbySpacesUseCase _getNearbySpacesUseCase = GetNearbySpacesUseCase();

  MapBloc() : super(GetNearbySpacesLoading()) {
    on<GetNearbySpaces>(_onGetNearbySpaces);
  }

  Future<void> _onGetNearbySpaces(GetNearbySpaces event, Emitter<MapState> emit) async {
    Log.event(runtimeType.toString(), event.toString());
    emit(GetNearbySpacesLoading());
    try {
      final result = await _getNearbySpacesUseCase.execute("Madrid", "Spain");
      result.fold(
          (failure) {
            emit(GetNearbySpacesFailure());
          },
          (spaces) {
            emit(GetNearbySpacesSuccess(spaces: spaces));
          }
      );
    } catch (error) {
      Log.info("Error in _onGetNearbySpaces: " + error.toString());
      emit(GetNearbySpacesFailure());
    }
  }

}
