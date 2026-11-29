

import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restro/features/inventory/products/data/repository/products_respo.dart';
import 'package:restro/features/inventory/products/presentation/bloc/product_event.dart';
import 'package:restro/features/inventory/products/presentation/bloc/product_state.dart';

class ProductBloc extends Bloc<ProductEvent,ProductState>{
    final ProductRepository _repo; 
    ProductBloc(this._repo) : super(ProductInitial()){
        on<LoadedProduct>((event,emit)async{
          try{
            emit(ProductLoading());
            final product = await _repo.getProduct();
            // log('$product');
            emit(ProductSuccess(product));
          } on DioException catch(e){
             emit(ProductFailure(e.message!));
          }catch (e){
            emit(ProductFailure('somthing went wrong'));
          }
        });
    }
}