
import 'package:dio/dio.dart';
import 'package:restro/core/utils/token_storage.dart';

class AuthInterceptor extends Interceptor{
  final TokenStorage _token;
  AuthInterceptor(this._token);

  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler)async {
      final token = await _token.getAccessToken();
      if(token != null){
        options.headers['Authorization'] = 'Bearer $token';
      }
      handler.next(options);
  }
}