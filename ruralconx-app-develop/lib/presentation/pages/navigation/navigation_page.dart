import 'package:flutter/material.dart';
import 'package:ruralconx/domain/entities/environment.dart';
import 'package:ruralconx/presentation/pages/courses/courses_page.dart';
import 'package:ruralconx/presentation/pages/events/events_page.dart';
import 'package:ruralconx/presentation/pages/home/home_page.dart';
import 'package:ruralconx/presentation/pages/map/map_page.dart';
import 'package:ruralconx/presentation/pages/navigation/nav_bar.dart';
import 'package:ruralconx/presentation/pages/profile/profile_page.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/session.dart';

class NavigationPage extends StatefulWidget {
  const NavigationPage({Key? key}) : super(key: key);

  @override
  State createState() => _NavigationPageState();
}

class _NavigationPageState extends State<NavigationPage> {

  int _selectedIndex = 0;

  static final List<Widget> _pages = <Widget>[
    HomePage(),
    MapPage(),
    EventsPage(),
    CoursesPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return _screen();
  }

  void _onItemPressed(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Scaffold _screen() {
    return Scaffold(
      appBar: Session.environment.isWeb? _topNavBar(): null,
      extendBodyBehindAppBar: true,
      extendBody: true,
      backgroundColor: AppColors.white,
      body: Center(
        child: _pages.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: Session.environment.isWeb? null: _bottomNavBar(),
    );
  }

  AppBar _topNavBar() {
    return AppBar(
      toolbarHeight: 100,
      elevation: 0,
      backgroundColor: Colors.transparent,
      title: NavBar(
          onItemPressed: _onItemPressed
      ),
    );
  }

  BottomAppBar _bottomNavBar() {
    return BottomAppBar(
      height: 100,
      elevation: 0,
      color: Colors.transparent,
      child: NavBar(
          onItemPressed: _onItemPressed
      ),
    );
  }
}
