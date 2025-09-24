import 'package:dartz/dartz.dart';
import 'package:ruralconx/data/repositories/event_repository_impl.dart';
import 'package:ruralconx/domain/entities/event.dart';
import 'package:ruralconx/domain/repositories/event_repository.dart';

class GetAllEventsUseCase {

  final EventRepository _repository = EventRepositoryImpl();

  Future<Either<Fail, List<Event>>> execute() async {
    List<Event> list = await _repository.getAllEvents();
    return Right(list);
  }

}