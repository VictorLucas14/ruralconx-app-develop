extension TextValidator on String {
  bool isValidEmail() {
    return RegExp(
        r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$')
        .hasMatch(this);
  }

  bool isValidUsername() {
    return RegExp(r'^(\w+(\w+_)*\w*){2,20}$').hasMatch(this);
  }

  bool isValidPassword() {
    return RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)[A-Za-z\d$@$!%*?&]{8,15}').hasMatch(this);
  }

  bool isValidHttpImage() {
    return RegExp(r"^(https)").hasMatch(this);
  }

  bool isValidVideo() {
    return RegExp(r"(\.mp4\?AWS)").hasMatch(this);
  }
}