import 'package:equatable/equatable.dart';
import 'package:restro/features/cart/data/model/cartModel.dart';
import 'package:restro/features/inventory/products/data/model/product_model.dart';

class CartEvent extends Equatable{
  const CartEvent();

  @override
  List<Object?> get props => [];
}

class AddCart extends CartEvent{
  final Product product;
  final int quantity;
  const AddCart({required this.product,this.quantity = 0});

  @override
  List<Object?> get props => [product,quantity];
}

class RemoveCart extends CartEvent{
  final Product product;
  final int quantity;
  const RemoveCart({required this.product,this.quantity = 0});

  @override
  List<Object?> get props => [product,quantity];
}

class EditOrder extends CartEvent {
  final String orderId;            // OrderModel.id (Mongo _id)
  final List<CartModel> carts;
  const EditOrder(this.orderId, this.carts);

  @override
  List<Object?> get props => [orderId, carts];
}

class ClearCart extends CartEvent {
  const ClearCart();
}
