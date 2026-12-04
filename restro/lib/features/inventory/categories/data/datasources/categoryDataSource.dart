
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:restro/core/constants/api_constatnt.dart';
import 'package:restro/core/network/app_exception.dart';
import 'package:restro/core/network/dio_client.dart';
import 'package:restro/features/auth/data/model/signInModelClass.dart';
import 'package:restro/features/auth/data/model/signUpModel.dart';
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

}