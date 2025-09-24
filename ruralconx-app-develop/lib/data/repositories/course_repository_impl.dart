import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ruralconx/domain/entities/event.dart';
import 'package:ruralconx/domain/repositories/course_repository.dart';

class CourseRepositoryImpl implements CourseRepository {

  final FirebaseFirestore db = FirebaseFirestore.instance;

  @override
  Future<List<Event>> getAllCourses() async {
    List<Event> result = [];

    await db.collection("courses").get().then((event) {
      for (var doc in event.docs) {
        result.add(Event.fromJson(doc.id, doc.data()));
      }
    });

    return result;
  }

}