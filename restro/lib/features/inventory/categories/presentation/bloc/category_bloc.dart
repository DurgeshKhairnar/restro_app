
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restro/features/inventory/categories/data/repository/categoryRepositry.dart';
import 'package:restro/features/inventory/categories/presentation/bloc/category_event.dart';
import 'package:restro/features/inventory/categories/presentation/bloc/category_state.dart';

class CategoryBloc extends Bloc<CategoryEvent,CategoryState>{
  final CategoryRepository _repo;
 CategoryBloc(this._repo) : super(CategoryInitial()){
    on<AddCategory>((event,emit)async{
        try{
            emit(CategoryLoading());
            await _repo.addCategory(event.data);
            emit(CategorySuccess());
        } on DioException catch(e){
             emit(CategoryFailuer(e.message!));
        } catch(e){
          log('category bloc ${e.toString()}');
          emit(CategoryFailuer('somthing went wrong'));
        }
    });
 }
}