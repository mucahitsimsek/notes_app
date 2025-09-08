class NoInternetConnection implements Exception {
  NoInternetConnection([this.message = 'No internet connection']);
  final String message;

  @override
  String toString() => 'NoInternetConnection: $message';
}

class UnAuthenticatedException implements Exception {
  UnAuthenticatedException([this.message = 'Not authenticated']);
  final String message;

  @override
  String toString() => 'UnAuthenticatedException: $message';
}
