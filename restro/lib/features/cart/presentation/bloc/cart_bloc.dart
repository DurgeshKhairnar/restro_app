
import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restro/features/cart/data/model/cartModel.dart';
import 'package:restro/features/cart/presentation/bloc/cart_event.dart';
import 'package:restro/features/cart/presentation/bloc/cart_state.dart';

class CartBloc extends Bloc<CartEvent,CartAdd>{

    CartBloc() : super(const CartAdd()){
      on<AddCart>((event,emit){
        final items = List<CartModel>.from(state.carts); 
        final i = items.indexWhere((i) => i.product.id == event.product.id);
        
        if(i == -1){
          items.add(CartModel(product: event.product,quantity:event.quantity));
        }else{
          items[i] = items[i].copyWith(quantity:items[i].quantity + event.quantity);
        }
        emit(state.copyWith(carts:items));
      });

       on<RemoveCart>((event,emit){
        final items = List<CartModel>.from(state.carts); 
        final i = items.indexWhere((i) => i.product.id == event.product.id);
        if(i == -1) return;
        
        if(items[i].quantity <= 1){
            items.removeAt(i);
        }else{
          items[i] = items[i].copyWith(quantity:items[i].quantity - 1);
        }
        
        emit(state.copyWith(carts:items));
      });

        on<EditOrder>((event, emit) {
        log('id = ${event.orderId}');
       emit(CartAdd(carts: event.carts, editingOrderId: event.orderId));
    });

      on<ClearCart>((event, emit) => emit(const  CartAdd()));
    }
}