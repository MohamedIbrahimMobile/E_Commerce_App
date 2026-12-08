abstract class AppErrors {
  String errors ;
  AppErrors({required this.errors});
}

class ServerError extends AppErrors{
  ServerError({ String message = 'Server down up please try again later.'}):super(errors: message);
}

class NetworkError extends AppErrors{
  NetworkError({String message = 'No Internet Connection please try again'}):super(errors: message);
}

class IgnoredError extends AppErrors{
  IgnoredError({String message = ''}):super(errors: message);
}

class UnKnownError extends AppErrors{
  UnKnownError({String message = 'Something went wrong please try again'}):super(errors: message);
}