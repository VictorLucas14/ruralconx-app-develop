import 'package:flutter/material.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/icons.dart';

class NavBar extends StatefulWidget {

  final Function? onItemPressed;

  const NavBar({Key? key,
    this.onItemPressed,
  }) : super(key: key);

  @override
  State createState() => _NavBarState();

}

class _NavBarState extends State<NavBar> {

  int index = 0;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 500,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(color: AppColors.shadow, spreadRadius: 0, blurRadius: 5),
        ],
        borderRadius: BorderRadius.all(Radius.circular(50))
      ),
      child: ClipRRect(
          borderRadius: BorderRadius.all(Radius.circular(50)),
          child: BottomNavigationBar(
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(AppIcons.home),
              label: 'Inicio',
            ),
            BottomNavigationBarItem(
              icon: Icon(AppIcons.location),
              label: 'Explorar',
            ),
            BottomNavigationBarItem(
              icon: Icon(AppIcons.events),
              label: 'Eventos',
            ),
            BottomNavigationBarItem(
              icon: Icon(AppIcons.courses),
              label: 'Cursos',
            ),
            BottomNavigationBarItem(
              icon: Icon(AppIcons.profile),
              label: 'Perfil',
            ),
          ],
          currentIndex: index,
          backgroundColor: AppColors.white,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          selectedItemColor: AppColors.blue,
          unselectedItemColor: AppColors.gray,
          onTap: (i) {
            setState(() {
              index = i;
            });
            widget.onItemPressed!(i);
          },
          type: BottomNavigationBarType.fixed,
          landscapeLayout: BottomNavigationBarLandscapeLayout.centered,
        ),
      ),
    );
  }

}