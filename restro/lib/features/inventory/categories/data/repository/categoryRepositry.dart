import 'dart:developer';

import 'package:restro/core/network/app_handleError.dart';
import 'package:restro/core/utils/token_storage.dart';
import 'package:restro/features/auth/data/model/signInModelClass.dart';
import 'package:restro/features/auth/data/model/signUpModel.dart';
import 'package:restro/features/inventory/categories/data/datasources/categoryDataSource.dart';
import 'package:restro/features/inventory/categories/data/model/categoryModel.dart';


class CategoryRepository{
  final  CategoryDataSource _remote;
  CategoryRepository(this._remote);

  Future<void> addCategory(CategoryModel data)async{
    try{
        await _remote.addCategory(data);
    }catch (e){
        log(e.toString());
        throw handleError(e);
    }
  }

}