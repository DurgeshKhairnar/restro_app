
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restro/features/orders/auth/data/repository/orderRepositry.dart';
import 'package:restro/features/orders/auth/presentation/bloc/order_event.dart';
import 'package:restro/features/orders/auth/presentation/bloc/order_state.dart';

class OrderBloc extends Bloc<OrderEvent,OrderState>{
  final OrderRepositry _repo;

   OrderBloc(this._repo) : super(OrderState()){
      on<AddOrderEvent>((event, emit) async{
        
      },);
   }
}