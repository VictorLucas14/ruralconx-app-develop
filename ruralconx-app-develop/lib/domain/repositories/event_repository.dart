import 'package:ruralconx/domain/entities/event.dart';

abstract class EventRepository {

  Future<List<Event>> getAllEvents();

}