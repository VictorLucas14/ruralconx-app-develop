import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ruralconx/domain/entities/event.dart';
import 'package:ruralconx/domain/repositories/event_repository.dart';

class EventRepositoryImpl implements EventRepository {

  final FirebaseFirestore db = FirebaseFirestore.instance;

  @override
  Future<List<Event>> getAllEvents() async {
    List<Event> result = [];

    await db.collection("events").get().then((event) {
      for (var doc in event.docs) {
        result.add(Event.fromJson(doc.id, doc.data()));
      }
    });

    return result;
  }

}