
import 'dart:developer';

import 'package:restro/core/constants/api_constatnt.dart';
import 'package:restro/core/network/app_exception.dart';
import 'package:restro/core/network/dio_client.dart';
import 'package:restro/features/orders/auth/data/model/OrderModel.dart';

class OrderDataSource{
  final DioClient _client;
  const OrderDataSource(this._client);

  Future<void>addOrder({required OrderModel data})async{
     final response = await _client.post(ApiConstant.addOrder,data:data);
     log(response.data);
     throw AppException('Add Order failed. Please try again.');
  }
}