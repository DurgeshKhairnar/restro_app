
import 'package:restro/core/network/app_handleError.dart';
import 'package:restro/features/inventory/products/data/datasource/product_datasource.dart';

class ProductRepository{
  final ProductDataSource _datasource;
  ProductRepository(this._datasource);

  Future<dynamic> getProduct()async{
    try{
      return _datasource.getProduct();
    }catch (e){
     throw handleError(e);
    }
  }
  
}