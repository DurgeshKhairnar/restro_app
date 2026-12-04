
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:restro/core/constants/api_constatnt.dart';
import 'package:restro/core/network/app_exception.dart';
import 'package:restro/core/network/dio_client.dart';
import 'package:restro/features/inventory/products/data/model/product_model.dart';

class ProductDataSource{
  final DioClient _client;
  ProductDataSource(this._client);



Future<FormData> _buildForm(Product product) async {

  final isNetworkImage =
      product.productImage.startsWith('http');

  final formData = FormData.fromMap({
    'productName': product.productName,
    'categoryName': product.categoryName,
    'price': product.price.toString(),

    if (!isNetworkImage)
      'productImage': await MultipartFile.fromFile(
        product.productImage,
        filename: product.productImage.split('/').last,
      ),
  });

  return formData;
}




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
    data: await  _buildForm(product),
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
   data: await  _buildForm(data)
  );

  if (response.statusCode == 200 || response.statusCode == 201) {
    return;
  }

  throw AppException('Update product failed. Please try again.');
}


}