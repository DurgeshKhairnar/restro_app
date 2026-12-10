import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:restro/features/cart/data/model/cartModel.dart';

class CartState extends Equatable{
    const CartState();

    @override
    List<Object> get props => [];
}

class CartInitial extends CartState{}

class CartLoading extends CartState{}

class CartSuccess extends CartState{}

class CartAdd extends CartState{
  final List<CartModel> carts;

  const CartAdd([this.carts = const[]]);


 int quantityOf(String? productId) {
    final i = carts.indexWhere((c) => c.product.id == productId);
    return i == -1 ? 0 : carts[i].quantity;
  }
    @override
    List<Object> get props => [carts];
}