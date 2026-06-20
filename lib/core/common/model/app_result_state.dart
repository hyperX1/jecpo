import 'dart:async';
import 'dart:io';

class AppResultState<T> {
  AppResultState._();
  factory AppResultState.loading(T msg) = LoadingState<T>;

  factory AppResultState.success(T value) = SuccessState<T>;

  factory AppResultState.error(T failure) = ErrorState<T>;
}

class LoadingState<T> extends AppResultState<T> {
  LoadingState(this.msg) : super._();
  final T msg;
}

class ErrorState<T> extends AppResultState<T> {
  Failure? failure;
  ErrorState(T error) : super._() {
    if (error is Failure) {
      failure = error;
      if (failure?.errorCode == 401) {
        print("Unauthenticated: ${failure?.errorCode}: ${failure?.message}");
        // Util.unauthenticatedUser(build);
      }
    } else if (error is HttpException) {
      failure = Failure(message: (error).message.toString(), errorCode: 1);
    } else if (error is SocketException || error is TimeoutException) {
      failure = Failure(
          message: (error as SocketException).message.toString(), errorCode: 2);
    } else if (error is FormatException) {
      failure = Failure(message: (error).message.toString(), errorCode: 3);
    } else {
      failure = Failure(message: error.toString(), errorCode: 5);
    }
  }

// void setError(T msg) {
//   if (msg is SocketException) {
//     message = (msg as SocketException).osError.message;
//   }
// }
}

class SuccessState<T> extends AppResultState<T> {
  final T value;
  SuccessState(this.value) : super._();
}

class Failure {
  String? message;
  int? errorCode = 0;

  Failure({
    required this.message,
    this.errorCode = 0,
  });

  Failure.fromJson(Map<String, dynamic> json) {
    message = json['errorMessage'][0];
    errorCode = json['errorCode'][0];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['errorMessage'] = message;
    data['errorCode'] = errorCode;
    return data;
  }
}
