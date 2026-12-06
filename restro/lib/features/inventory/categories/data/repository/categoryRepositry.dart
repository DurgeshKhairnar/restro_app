import 'dart:developer';

import 'package:restro/core/network/app_handleError.dart';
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

  Future<List<CategoryModel>> fetchCategory()async{
    try{
       return await _remote.fetchCategory();
    }catch (e){
        log(e.toString());
        throw handleError(e);
    }
  }

   Future<void> deleteCategory(String id)async{
    try{
        await _remote.deleteCategory(id);
    }catch (e){
        log(e.toString());
        throw handleError(e);
    }
  }

  Future<void> updateCategory(String id,CategoryModel data)async{
    try{
        await _remote.updateCategory(id,data);
    }catch (e){
        log(e.toString());
        throw handleError(e);
    }
  }

}