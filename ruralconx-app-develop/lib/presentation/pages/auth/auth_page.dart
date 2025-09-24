import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:ruralconx/data/repositories/auth_repository_impl.dart';
import 'package:ruralconx/presentation/pages/login/login_page.dart';
import 'package:ruralconx/presentation/pages/navigation/navigation_page.dart';
import 'package:ruralconx/utils/session.dart';

class AuthPage extends StatefulWidget {

  const AuthPage({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: AuthRepositoryImpl().authStateChanges,
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          User user = snapshot.data as User;
          if (user.emailVerified) {
            Session.profile.id = user.uid;
            return const NavigationPage();
          } else {
            return const LoginPage();
          }
        } else {
          return const LoginPage();
        }
      },
    );
  }

}
