import 'package:dartz/dartz.dart';
import 'package:ruralconx/data/repositories/course_repository_impl.dart';
import 'package:ruralconx/domain/entities/event.dart';
import 'package:ruralconx/domain/repositories/course_repository.dart';

class GetAllCoursesUseCase {

  final CourseRepository _repository = CourseRepositoryImpl();

  Future<Either<Fail, List<Event>>> execute() async {
    List<Event> list = await _repository.getAllCourses();
    return Right(list);
  }

}