
enum Environment {
  ANDROID,
  IOS,
  WEB
}

extension EnvironmentExtension on Environment {
  bool get isAndroid => this == Environment.ANDROID;
  bool get isIOS => this == Environment.IOS;
  bool get isWeb => this == Environment.WEB;
}