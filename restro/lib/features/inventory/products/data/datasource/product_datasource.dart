
import 'dart:developer';

import 'package:restro/core/constants/api_constatnt.dart';
import 'package:restro/core/network/app_exception.dart';
import 'package:restro/core/network/dio_client.dart';
import 'package:restro/features/inventory/products/data/model/product_model.dart';

class ProductDataSource{
  final DioClient _client;
  ProductDataSource(this._client);

  Future<List<Product>> getProduct() async{
    final response = await _client.get(ApiConstant.getAllProducts);
    if(response.statusCode == 200 || response.statusCode == 201){
      log('${response.data['data']}');
      List<dynamic> data = response.data['data'];
      final productList = data.map((json) => Product.fromJson(json)).toList();
      log('${productList.length}');
      return productList;
    }
    return throw AppException('Fetch Product failed. Please try again.');
  }

  Future<void> addProduct({required Product product}) async {
  final response = await _client.post(
    ApiConstant.addProduct,
    data: product.toJson(),
  );

  if (response.statusCode == 200 || response.statusCode == 201) {
    return;
  }

  throw AppException('Add product failed. Please try again.');
}

 Future<void> deleteProduct({required String id}) async {
  final response = await _client.delete(
   path:'${ApiConstant.deleteProduct}$id',
  );

  if (response.statusCode == 200 || response.statusCode == 204) {
    return;
  }

  throw AppException('Delete product failed. Please try again.');
}

 Future<void> updateProduct({required String id,required Product data}) async {
  final response = await _client.put(
   path:'${ApiConstant.editProduct}$id',
   data:data
  );

  if (response.statusCode == 200 || response.statusCode == 201) {
    return;
  }

  throw AppException('Update product failed. Please try again.');
}


}