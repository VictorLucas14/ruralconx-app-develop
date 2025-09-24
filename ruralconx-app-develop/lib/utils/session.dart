
import 'package:ruralconx/domain/entities/environment.dart';
import 'package:ruralconx/domain/entities/profile.dart';
import 'package:ruralconx/utils/constants.dart';

class Session {

  static late Environment environment;

  static Profile profile = Constants.emptyProfile;

  static bool completeDialogShowed = false;

}