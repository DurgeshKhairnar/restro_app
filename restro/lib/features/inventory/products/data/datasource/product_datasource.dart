
import 'dart:developer';

import 'package:restro/core/constants/api_constatnt.dart';
import 'package:restro/core/network/dio_client.dart';

class ProductDataSource{
  final DioClient _client;
  ProductDataSource(this._client);

  Future<dynamic> getProduct() async{
    log('calling');
    final response = await _client.get(ApiConstant.getAllProducts);
    if(response.statusCode == 200 || response.statusCode == 201){
      log('${response.data['data']}');
      return response.data['data'];
    }
  }

}