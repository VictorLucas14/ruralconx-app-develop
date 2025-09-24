import 'package:ruralconx/domain/entities/event.dart';

abstract class CourseRepository {

  Future<List<Event>> getAllCourses();

}