import 'strings.dart';

class AppException implements Exception {
  final dynamic message;
  final _prefix;
  final int? statusCode;
  AppException([this.message, this._prefix, this.statusCode]);

  @override
  String toString() {
    return "$_prefix $message";
  }
}

class FetchDataException extends AppException {
  FetchDataException([dynamic msg, int? statusCode])
      : super(msg, ExceptionPrefix.errorDuringCommunication, statusCode);
}

class InvalidInputException extends AppException {
  InvalidInputException([dynamic msg, int? statusCode])
      : super(msg, ExceptionPrefix.invalidInput, statusCode);
}

class BadRequestException extends AppException {
  BadRequestException([dynamic msg, int? statusCode])
      : super(msg, ExceptionPrefix.invalidRequest, statusCode ?? 400);
}

class UnAuthoriseException extends AppException {
  UnAuthoriseException([dynamic msg, int? statusCode])
      : super(msg, ExceptionPrefix.unAuthoriseRequest, statusCode ?? 401);
}

class InformationalException extends AppException {
  InformationalException([dynamic msg, int? statusCode])
      : super(msg, ExceptionPrefix.someInformationalRequest, statusCode);
}

class RedirectionStatusException extends AppException {
  RedirectionStatusException([dynamic msg, int? statusCode])
      : super(msg, ExceptionPrefix.redirectionStatusRequest, statusCode);
}

class NotFoundException extends AppException {
  NotFoundException([dynamic msg, int? statusCode])
      : super(msg, ExceptionPrefix.notFoundRequest, statusCode ?? 404);
}

class ErrorFromServerSideException extends AppException {
  ErrorFromServerSideException([dynamic msg, int? statusCode])
      : super(msg, ExceptionPrefix.errorFromServerSide, statusCode ?? 500);
}

class ServerRequestTimeOutException extends AppException {
  ServerRequestTimeOutException([dynamic msg, int? statusCode])
      : super(msg, ExceptionPrefix.serverRequestTimeOut, statusCode ?? 408);
}

class ClientException extends AppException {
  ClientException([dynamic msg, int? statusCode])
      : super(msg, ExceptionPrefix.errorFromClientSide, statusCode);
}

class RouteException implements Exception {
  final String message;
  const RouteException(this.message);
}
