
class Response {

  Value state = Value.empty;

  Response(this.state);

  bool isLoading() {
    return state == Value.loading;
  }

  bool isFailure() {
    return state == Value.failure;
  }

  bool isSuccess() {
    return state == Value.success;
  }

  @override
  String toString() {
    if (isLoading()) {
      return "Loading";
    } else if (isFailure()) {
      return "Failure";
    } else if (isSuccess()) {
      return "Success";
    } else {
      return '';
    }
  }

}

enum Value {
  empty,
  loading,
  failure,
  success
}