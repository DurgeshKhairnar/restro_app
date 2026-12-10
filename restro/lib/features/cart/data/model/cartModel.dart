import 'package:restro/features/inventory/products/data/model/product_model.dart';

class CartModel{
  final Product product;
  final int quantity;

  const CartModel({required this.product,this.quantity = 0});

    CartModel copyWith({int? quantity}) =>
      CartModel(product: product, quantity: quantity ?? this.quantity);

}