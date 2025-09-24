import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ruralconx/domain/entities/event.dart';
import 'package:ruralconx/domain/usecases/course/get_all_courses_usecase.dart';
import 'package:ruralconx/utils/log.dart';

part 'course_event.dart';
part 'course_state.dart';

class CourseBloc extends Bloc<CourseEvent, CourseState> {

  final GetAllCoursesUseCase _getAllCoursesUseCase = GetAllCoursesUseCase();

  CourseBloc() : super(GetAllCoursesLoading()) {
    on<GetAllCourses>(_onGetAllCourses);
  }

  Future<void> _onGetAllCourses(GetAllCourses event, Emitter<CourseState> emit) async {
    Log.event(runtimeType.toString(), event.toString());
    emit(GetAllCoursesLoading());
    try {
      final result = await _getAllCoursesUseCase.execute();
      result.fold(
          (failure) {
            emit(GetAllCoursesFailure());
          },
          (courses) {
            emit(GetAllCoursesSuccess(courses: courses));
          }
      );
    } catch (error) {
      Log.info("Error in _onGetAllCourses: " + error.toString());
      emit(GetAllCoursesFailure());
    }
  }

}
