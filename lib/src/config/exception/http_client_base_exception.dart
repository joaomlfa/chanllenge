import 'dart:io';

import 'package:dio/dio.dart';
import 'package:nubank_challenge/generated/l10n.dart';
import 'package:nubank_challenge/src/config/failure/failure_model.dart';
import 'package:nubank_challenge/src/config/http/http_request_default.dart';

class HttpClientBaseException implements Exception {
  late DioException _httpError;
  late String message;
  final S s = S();

  HttpClientBaseException.fromDioError(DioException httpError) {
    _httpError = httpError;
    switch (httpError.type) {
      case DioExceptionType.cancel:
        message = 'Request to API server was cancelled';
        break;
      case DioExceptionType.connectionTimeout:
        message = 'Connection timeout with API server';
        break;
      case DioExceptionType.receiveTimeout:
        message = 'Receive timeout in connection with API server';
        break;
      case DioExceptionType.badResponse:
        message = _handleError(
          httpError.response?.statusCode,
          httpError.response?.data,
        );
        break;
      case DioExceptionType.sendTimeout:
        message = 'Send timeout in connection with API server';
        break;
      case DioExceptionType.unknown:
        if (httpError.error is SocketException ||
            httpError.message != null &&
                httpError.message!.contains('SocketException')) {
          message = s.noInternet;
          break;
        }
        message = 'Unexpected error occurred';
        break;
      case DioExceptionType.connectionError:
        message = s.noInternet;
        break;
      default:
        message = 'Something went wrong';
        break;
    }
  }

  String _handleError(int? statusCode, dynamic error) {
    if (HttpRequestDefault.serverErrorStatusCodes.contains(statusCode)) {
      return s.serverError;
    } else {
      if (error is Map<String, dynamic>) {
        return error.values.first.toString();
      }
      return error ?? s.serverError;
    }
  }

  FailureModel toModel() {
    FailureModel model = FailureModel(
      message: message,
      code: _httpError.response?.statusCode,
    );
    return model;
  }
}
