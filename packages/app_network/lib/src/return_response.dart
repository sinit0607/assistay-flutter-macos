import 'package:dio/dio.dart';
import 'status_codes.dart';
import 'exceptions.dart';
import 'app_logs.dart';
import 'app_network_client.dart';

/// A helper class that standardizes API responses and exceptions.
class ReturnResponse {
  /// Handles Dio responses or errors and returns parsed data or throws appropriate exceptions.
  static dynamic handler({DioException? error, Response? response}) {
    if (response != null && StatusCodes.success.contains(response.statusCode)) {
      return response.data;
    } else {
      return _handleError(error);
    }
  }

  static dynamic _handleError(DioException? error) {
    final int? statusCode = error?.response?.statusCode;
    final DioException errorData = extractErrorData(error);
    final dynamic responseData = errorData.response?.data;
    final String? responseText = responseData?.toString();
    final dynamic errorMsg = responseData ?? responseText;

    if (StatusCodes.informational.contains(statusCode)) {
      Log.e(InformationalException(errorMsg, statusCode));
      throw InformationalException(errorMsg, statusCode);
    } else if (StatusCodes.redirection.contains(statusCode)) {
      Log.e(RedirectionStatusException(errorMsg, statusCode));
      throw RedirectionStatusException(errorMsg, statusCode);
    } else if (StatusCodes.badRequest.contains(statusCode)) {
      Log.e(BadRequestException(errorMsg, statusCode));
      throw BadRequestException(errorMsg, statusCode);
    } else if (StatusCodes.unauthorized.contains(statusCode)) {
      if (AppNetworkClient.onUnauthorized != null) {
        AppNetworkClient.onUnauthorized!();
      }
      Log.e(UnAuthoriseException(errorMsg, statusCode));
      throw UnAuthoriseException(errorMsg, statusCode);
    } else if (StatusCodes.notFound.contains(statusCode)) {
      Log.e(NotFoundException(errorMsg, statusCode));
      throw NotFoundException(errorMsg, statusCode);
    } else if (StatusCodes.requestTimeout.contains(statusCode)) {
      Log.e(ServerRequestTimeOutException(errorMsg, statusCode));
      throw ServerRequestTimeOutException(errorMsg, statusCode);
    } else if (StatusCodes.clientError.contains(statusCode)) {
      Log.e(ClientException(errorMsg, statusCode));
      throw ClientException(errorMsg, statusCode);
    } else if (StatusCodes.serverError.contains(statusCode)) {
      Log.e(ErrorFromServerSideException(errorMsg, statusCode));
      throw ErrorFromServerSideException(errorMsg, statusCode);
    } else {
      final unknown = FetchDataException(
        "Error communicating with server (Status Code: $statusCode)",
        statusCode,
      );
      Log.e(unknown);
      throw unknown;
    }
  }
}

DioException extractErrorData(DioException? error) {
  return DioException(
    response: Response(
      data: error?.response?.data,
      statusCode: error?.response?.statusCode,
      requestOptions: error!.requestOptions,
    ),
    requestOptions: error.requestOptions,
    type: error.type,
  );
}
