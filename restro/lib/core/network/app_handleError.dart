import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:restro/core/network/app_exception.dart';

AppException handleError(Object error) {
  log('handleError original: $error');

  if (error is AppException) return error;

  if (error is DioException) {
    if (error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.receiveTimeout ||
        error.type == DioExceptionType.sendTimeout) {
      return AppException('Request timed out. Please try again.');
    }

    if (error.type == DioExceptionType.connectionError) {
      return AppException('Cannot connect to server.');
    }

    final response = error.response;
    if (response != null) {
      final data = response.data;

      if (data is Map) {
        final msg = (data['message'] ?? data['error'] ?? data['msg'])?.toString();
        if (msg != null && msg.trim().isNotEmpty) return AppException(msg);
      }
      log('status code = ${response.statusCode}');
      switch (response.statusCode) {
        case 400:
          return AppException('Invalid data. Please check and try again.');
        case 401:
          return AppException('Session expired. Please login again.');
        case 404:
          return AppException('Not found.');
        case 409:
          return AppException('This item already exists.');
        case 500:
          return AppException('Server error. Try again later.');
      }
    }
  }

  return AppException('Something went wrong.');
}