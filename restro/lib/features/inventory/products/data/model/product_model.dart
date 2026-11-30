
import 'package:equatable/equatable.dart';

class Product extends Equatable{
  final String? id;
  final String productImage;
  final String productName;
  final String categoryName;
  final String price;

  const Product({
      this.id,
      required this.productImage,
      required this.productName,
      required this.categoryName,
      required this.price
  });

    factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: (json['_id'] ?? '').toString(),
      productImage: (json['productImage'] ?? '').toString(),
      productName: (json['productName'] ?? '').toString(),
      categoryName: (json['categoryName'] ?? '').toString(),
      price: (json['price'] ?? '')?.toString() ?? '',
    );
  }

   Map<String, dynamic> toJson() => {
        'productImage': productImage,
        'productName': productName,
        'categoryName': categoryName,
        'price': price,
      };
  
  @override
  List<Object?> get props => [id,productImage,categoryName,price];
}