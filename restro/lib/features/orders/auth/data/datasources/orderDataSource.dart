
import 'dart:developer';

import 'package:restro/core/constants/api_constatnt.dart';
import 'package:restro/core/network/app_exception.dart';
import 'package:restro/core/network/dio_client.dart';
import 'package:restro/features/orders/auth/data/model/OrderModel.dart';

class OrderDataSource{
  final DioClient _client;
  const OrderDataSource(this._client);

  Future<void>addOrder({required OrderModel data})async{
    log('data = ${data.toMap()}');
     final response = await _client.post(ApiConstant.addOrder,data:data.toMap());
     log(response.data.toString());
     throw AppException('Add Order failed. Please try again.');
  }

  Future<List<OrderModel>> getOrder() async {
  final response = await _client.get(ApiConstant.getOrder);

  if (response.statusCode == 200) {
    final raw = response.data is Map ? response.data['data'] : null;
    final list = raw is List ? raw : <dynamic>[];

    return list
        .map((e) => OrderModel.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
  }
  throw AppException('Get Order failed. Please try again.');
}

}