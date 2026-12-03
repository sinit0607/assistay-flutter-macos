import 'package:dio/dio.dart';

abstract class AppNetworkClient {
  Dio get dio;

  /// Callback to handle unauthorized errors (e.g. log out the user)
  static void Function()? onUnauthorized;
}
