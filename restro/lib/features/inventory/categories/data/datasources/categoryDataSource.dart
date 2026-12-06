
import 'dart:convert';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:restro/core/constants/api_constatnt.dart';
import 'package:restro/core/network/app_exception.dart';
import 'package:restro/core/network/dio_client.dart';
import 'package:restro/features/inventory/categories/data/model/categoryModel.dart';



class CategoryDataSource{
  final DioClient _client;
  CategoryDataSource(this._client);

  Future<FormData> _buildForm(CategoryModel data)async{
    final categoryImage = data.categoryImage.startsWith('http');
    final formData = FormData.fromMap({
        'categoryName':data.categoryName,
        if(!categoryImage)
        'categoryImage': await MultipartFile.fromFile(data.categoryImage,
        filename:data.categoryImage
        )
    });
      return formData;
  }

  Future<void> addCategory(CategoryModel data)async{
    final response = await _client.post(ApiConstant.addCategory,data:await _buildForm(data));
    if(response.statusCode == 201){
      log('${response.data}');
      return;
    }
    throw AppException('Failed to Add Category');
  }

    Future<List<CategoryModel>> fetchCategory()async{
    final response = await _client.get(ApiConstant.getCategory);
    if(response.statusCode == 200 || response.statusCode == 201){
      log('response fetch category = ${response.data}');
      List<dynamic> data = response.data['data'];
      return data.map((json) => CategoryModel.fromJson(json)).toList();
    }
    throw AppException('Failed to Add Category');
  }

   Future<void> deleteCategory(String id)async{
    log(ApiConstant.deleteCategory + id);
    final response = await _client.delete(path:ApiConstant.deleteCategory + id);
    if(response.statusCode == 201 || response.statusCode == 200 || response.statusCode == 204){
      log('${response.data}');
      return;
    }
    throw AppException('Failed to Delete Category');
  }

   Future<void> updateCategory(String id,CategoryModel data)async{
    final response = await _client.put(path:ApiConstant.updateCategory + id,data:await _buildForm(data));
    if(response.statusCode == 201 || response.statusCode == 200 || response.statusCode == 204){
      log('${response.data}');
      return;
    }
    throw AppException('Failed to Update Category');
  }

}