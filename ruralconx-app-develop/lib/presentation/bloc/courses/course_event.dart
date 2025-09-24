part of 'course_bloc.dart';

abstract class CourseEvent extends Equatable {

  const CourseEvent();

  @override
  List<Object> get props => [];
}

class GetAllCourses extends CourseEvent {

  const GetAllCourses();

  @override
  List<Object> get props => [];
}
