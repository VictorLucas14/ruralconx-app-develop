import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ruralconx/domain/entities/service.dart';
import 'package:ruralconx/domain/usecases/services/get_services_usecase.dart';
import 'package:ruralconx/utils/log.dart';

part 'services_event.dart';
part 'services_state.dart';

class ServicesBloc extends Bloc<ServicesEvent, ServicesState> {

  final GetServicesUseCase _getServicesUseCase = GetServicesUseCase();

  ServicesBloc() : super(GetServicesLoading()) {
    on<GetServices>(_onGetServices);
  }

  Future<void> _onGetServices(GetServices event, Emitter<ServicesState> emit) async {
    Log.event(runtimeType.toString(), event.toString());
    emit(GetServicesLoading());
    try {
      final result = await _getServicesUseCase.execute(event.spaceId);
      result.fold(
          (failure) {
            emit(GetServicesFailure());
          },
          (services) {
            emit(GetServicesSuccess(services: services));
          }
      );
    } catch (error) {
      Log.info("Error in _onGetServices: " + error.toString());
      emit(GetServicesFailure());
    }
  }

}
