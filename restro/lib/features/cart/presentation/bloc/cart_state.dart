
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

  final String? editingOrderId;


  const CartAdd({this.carts = const[] , this.editingOrderId});

 bool get isEditing => editingOrderId != null;

  bool get isEmpty => carts.isEmpty;
  bool get isNotEmpty => carts.isNotEmpty;

  /// number of different products
  int get totalProducts => carts.length;

  /// total quantity: 2 pizza + 1 burger = 3
  int get totalItems => carts.fold<int>(0, (sum, c) => sum + c.quantity);

  /// total price: sum of (price * quantity)
double get totalPrice => carts.fold<double>(
      0,
      (sum, c) =>
          sum + (double.tryParse(c.product.price.toString()) ?? 0) * c.quantity,
    );
  /// same as totalPrice, kept so your existing cart.total() calls still work
  double total() => totalPrice;

    CartAdd copyWith({List<CartModel>? carts, String? editingOrderId}) =>
      CartAdd(
        carts: carts ?? this.carts,
        editingOrderId: editingOrderId ?? this.editingOrderId,
      );

 int quantityOf(String? productId) {
    final i = carts.indexWhere((c) => c.product.id == productId);
    return i == -1 ? 0 : carts[i].quantity;
  }
    @override
    List<Object> get props => [carts];
}




