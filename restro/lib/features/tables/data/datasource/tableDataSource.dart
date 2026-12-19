

import 'dart:developer';

import 'package:restro/core/constants/api_constatnt.dart';
import 'package:restro/core/network/app_exception.dart';
import 'package:restro/core/network/dio_client.dart';
import 'package:restro/features/tables/data/model/table_model.dart';

class TableDataSource{
 final DioClient _client;
 TableDataSource(this._client);

  Future<void>addTable({required TableModel data})async{
      log('data = $data');
      final response = await _client.post(ApiConstant.createTable,data:data.toJson());
      if(response.statusCode == 201 || response.statusCode == 201) return;
      throw AppException('Add Tables failed. Please try again.');
  }

  Future<List<TableModel>> getTable()async{
    final response = await _client.get(ApiConstant.getTable);
    
    if(response.statusCode == 200 || response.statusCode == 201){
      List<dynamic> data = response.data['data'];
      return data.map((item) =>TableModel.fromJson(item)).toList();
    }
    throw AppException('get Tables failed. Please try again.');
  }

}