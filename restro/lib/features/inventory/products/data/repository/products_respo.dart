
import 'dart:developer';

import 'package:restro/core/network/app_handleError.dart';
import 'package:restro/features/inventory/products/data/datasource/product_datasource.dart';
import 'package:restro/features/inventory/products/data/model/product_model.dart';

class ProductRepository{
  final ProductDataSource _datasource;
  ProductRepository(this._datasource);

  Future<List<Product>> getProduct()async{
    try{
      final product = await _datasource.getProduct();
      log('${product.length}'); 
      return product;
    }catch (e){
     throw handleError(e);
    }
  }

  Future<void> addProduct({required Product product})async{
    try{
     await _datasource.addProduct(product:product);
    }catch (e){
     throw handleError(e);
    }
  }

   Future<void> deleteProduct({required String id})async{
    try{
     await _datasource.deleteProduct(id:id);
    }catch (e){
     throw handleError(e);
    }
  }

   Future<void> updateProduct({required String id,required Product product})async{
    try{
     await _datasource.updateProduct(id:id,data:product);
    }catch (e){
     throw handleError(e);
    }
  }
  
}