import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ruralconx/domain/entities/event.dart';
import 'package:ruralconx/presentation/bloc/courses/course_bloc.dart';
import 'package:ruralconx/presentation/pages/courses/course_item.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/log.dart';
import 'package:ruralconx/widgets/search_bar.dart' as ruralconx;

/// ----------------------------------------------------------------------------
/// BUILDER
/// ----------------------------------------------------------------------------

class CoursesPage extends StatefulWidget {

  const CoursesPage({Key? key}): super(key: key);

  @override
  State<StatefulWidget> createState() => _CoursesPageState();
}

class _CoursesPageState extends State<CoursesPage> {

  final TextEditingController _searchController = TextEditingController();

  List<Event>? courses = [];
  BuildContext? _blocContext;

  @override
  void initState() {
    super.initState();
  }

/// ----------------------------------------------------------------------------
/// LISTENER
/// ----------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => CourseBloc()..add(const GetAllCourses()))
        ],
        child: BlocListener<CourseBloc, CourseState>(
          listener: (context, state) {
            Log.state(context, state);
            _blocContext = context;

            if (state is GetAllCoursesFailure) {

            } else if (state is GetAllCoursesFailure) {

            } else if (state is GetAllCoursesSuccess) {
              setState(() {
                courses = state.courses;
              });
            }
          },
          child: _screen(),
        ));
  }

/// ----------------------------------------------------------------------------
/// VIEW
/// ----------------------------------------------------------------------------

  Widget _screen() {
    return Scaffold(
      appBar: _appBar() as PreferredSizeWidget?,
      backgroundColor: AppColors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _searchBar(),
          const SizedBox(height: 20),
          _list()
        ],
      ),
    );
  }

  Widget _appBar() {
    return AppBar(
        elevation: 0,
        backgroundColor: AppColors.white,
        title: const Text(
          "Cursos",
          style: TextStyle(color: AppColors.black),
        ));
  }

  Widget _searchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: LayoutBuilder(
        builder: (context, constraints) {
          double maxWidth = constraints.maxWidth > 750 ? 750 : constraints.maxWidth;
          return Center(
            child: SizedBox(
              width: maxWidth,
              child: ruralconx.SearchBar(
                hint: 'Busca un curso...',
                controller: _searchController,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _list() {
    return Expanded(
      child: ListView.builder(
        physics: const BouncingScrollPhysics(),
        itemCount: courses!.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: CourseItem(course: courses![index]),
          );
        },
      ),
    );
  }


}
