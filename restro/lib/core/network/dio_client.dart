import 'package:dio/dio.dart';
import 'package:restro/core/constants/api_constatnt.dart';
import 'package:restro/core/network/interceptors/auth_interceptors.dart';
import 'package:restro/core/utils/token_storage.dart';

class DioClient{
  late final Dio dio;
    final tokenStorage = TokenStorage();

  DioClient(){

    dio = Dio(BaseOptions(
      baseUrl:ApiConstant.baseUrl,
      receiveTimeout:Duration(seconds:30),
      connectTimeout:Duration(seconds:30),
      headers:{'content-Type':'Application/json', 'Accept': 'application/json'}
    ));
    dio.interceptors.add(AuthInterceptor(tokenStorage));
  }

  Future<Response> post(String path,{dynamic data,Options? options}) 
  => dio.post(path,data:data,options:options);

  Future<Response> get(String path) => dio.get(path);
  
  Future<Response> delete({required String path}) 
  => dio.delete(path);

    Future<Response> put({required String path,required dynamic data}) 
  => dio.put(path,data:data);

    Future<Response> patch({required String path,required dynamic data}) 
  => dio.patch(path,data:data);

}