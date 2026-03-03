import 'package:dio/dio.dart';
import 'api_error.dart';

class ApiExceptions {
  static const String noInternetConnection = 'No internet connection';
  static const String timeout = 'Request timed out';
  static const String unauthorized = 'Unauthorized access';
  static const String notFound = 'Resource not found';
  static const String internalServerError = 'Internal server error';
  static const String unknownError = 'An unknown error occurred';
  static ApiError handleDioError(DioException error) {
    if (error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.sendTimeout ||
        error.type == DioExceptionType.receiveTimeout) {
      return ApiError(message: timeout);
    } else if (error.type == DioExceptionType.badResponse) {
      switch (error.response?.statusCode) {
        case 401:
          return ApiError(message: unauthorized, statusCode: 401);
        case 404:
          return ApiError(message: notFound, statusCode: 404);
        case 500:
          return ApiError(message: internalServerError, statusCode: 500);
        default:
          return ApiError(
            message: error.response?.data['message'] ?? unknownError,
            statusCode: error.response?.statusCode,
          );
      }
    } else if (error.type == DioExceptionType.unknown) {
      return ApiError(message: noInternetConnection);
    } else {
      return ApiError(message: unknownError);
    }
  }
}
