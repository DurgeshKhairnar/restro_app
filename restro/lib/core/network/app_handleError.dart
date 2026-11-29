import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:restro/core/network/app_exception.dart';

AppException handleError(Object error){
    
    if(error is DioException){
      log('${error.type}');
        if(error.type == DioExceptionType.connectionTimeout || error.type == DioExceptionType.receiveTimeout ||
        error.type == DioExceptionType.sendTimeout){
          return AppException('Request time Out,Pleses try again');
        }

        if(error.type == DioExceptionType.connectionError){
           return AppException('No internet connection');
        }

        if(error.response != null){

          final data = error.response!.data;

          if(data is Map && data['message'] != null){
              return AppException(data['message'].toString());
          }

          if(error.response!.statusCode == 401){
              return AppException('Wrong Password or UserName');
          }

           if (error.response!.statusCode == 500) {
            return AppException('Server error. Try again later.');
          }

        }
        return AppException('Somthing Went Wrong');
    }
return AppException('Somthing Went Wrong');
}