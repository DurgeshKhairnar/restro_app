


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
            emit(ProductSuccess(product));
          } on DioException catch(e){
             emit(ProductFailure(e.message!));
          }catch (e){
            emit(ProductFailure('somthing went wrong'));
          }
        });

        on<AddProduct>((event,emit)async{
           try{
            emit(ProductLoading());
            await _repo.addProduct(product:event.product);
             emit(ProductAdded());
             add(LoadedProduct());  
          } on DioException catch(e){
             emit(ProductFailure(e.message!));
             add(LoadedProduct());  
          }catch (e){
             log('add product error: $e');
            emit(ProductFailure(e.toString()));
          }
        });

          on<DeleteProduct>((event,emit)async{
           try{
            emit(ProductLoading());
            await _repo.deleteProduct(id:event.id);
             emit(ProductDelete());
             add(LoadedProduct());  
          } on DioException catch(e){
             emit(ProductFailure(e.message!));
             add(LoadedProduct());  
          }catch (e){
             log('delete product error: $e');
            emit(ProductFailure(e.toString()));
          }
        });

          on<UpdateProduct>((event,emit)async{
           try{
            emit(ProductLoading());
            await _repo.updateProduct(id:event.id,product:event.product);
             emit(ProductUpdate());
             add(LoadedProduct());  
          } on DioException catch(e){
             emit(ProductFailure(e.message!));
             add(LoadedProduct());  
          }catch (e){
             log('Update product error: $e');
            emit(ProductFailure(e.toString()));
          }
        });
    }
}