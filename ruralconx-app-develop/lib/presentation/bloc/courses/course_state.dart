part of 'course_bloc.dart';

abstract class CourseState extends Equatable {

  const CourseState();

  @override
  List<Object?> get props => [];
}

/// GET ALL COURSES

class GetAllCoursesLoading extends CourseState { }

class GetAllCoursesFailure extends CourseState { }

class GetAllCoursesSuccess extends CourseState {

  final List<Event>? courses;

  const GetAllCoursesSuccess({this.courses});

  @override
  List<Object?> get props => [courses];
}
