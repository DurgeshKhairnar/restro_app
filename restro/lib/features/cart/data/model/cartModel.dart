import 'package:equatable/equatable.dart';
import 'package:restro/features/inventory/products/data/model/product_model.dart';

class CartModel extends Equatable {
  final Product product;
  final int quantity;

  const CartModel({required this.product, this.quantity = 1});
  
    double get price => double.tryParse(product.price.toString()) ?? 0;


  double get total => price * quantity;

  CartModel copyWith({int? quantity}) =>
      CartModel(product: product, quantity: quantity ?? this.quantity);

  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      product: Product.fromJson(
        Map<String, dynamic>.from(json['product'] as Map),
      ),
      quantity: (json['quantity'] as num?)?.toInt() ?? 1,
    );
  }

  Map<String, dynamic> toJson() => {
        'productId': product.id,
        'quantity': quantity,
      };

  @override
  List<Object?> get props => [product, quantity];
}