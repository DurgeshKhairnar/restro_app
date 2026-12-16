
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restro/features/orders/auth/data/repository/orderRepositry.dart';
import 'package:restro/features/orders/auth/presentation/bloc/order_event.dart';
import 'package:restro/features/orders/auth/presentation/bloc/order_state.dart';

class OrderBloc extends Bloc<OrderEvent,OrderState>{
  final OrderRepositry _repo;

   OrderBloc(this._repo) : super(OrderInitial()){
      on<AddOrderEvent>((event, emit) async{
         try{
            emit(OrderLoading());
            await _repo.addOrder(data: event.order);
            emit(OrderSuccess());
         } on DioException catch(e){
            emit(OrderFailuer(e.message.toString()));
         } catch (e){
            log(e.toString());
            emit(OrderFailuer('Somthing went wrong'));
         }
      },);

    on<GetOrderEvent>((event, emit) async {
  try {
    emit(OrderLoading());

    final response = await _repo.getOrder();

    log('Orders received: ${response?.length}');

    emit(OrderFetch(response ?? []));

  } on DioException catch (e) {
    log('Dio error: ${e.response?.data}');
    emit(OrderFailuer(
      e.message ?? 'Something went wrong',
    ));
  } catch (e) {
    log('Error: $e');
    emit(OrderFailuer('Something went wrong'));
  }
});

   on<UpdateOrderEvent>((event, emit) async{
         try{
            emit(OrderLoading());
            
            await _repo.updateOrder(id:event.id,data: event.order);
            emit(OrderSuccess());
         } on DioException catch(e){
            emit(OrderFailuer(e.message.toString()));
         } catch (e){
            log(e.toString());
            emit(OrderFailuer('Somthing went wrong'));
         }
      },);

      on<ChangeStatustOrderEvent>((event, emit) async{
         try{
            emit(OrderLoading());
            
            await _repo.updateStatus(id:event.id);
            emit(OrderChackIn());
         } on DioException catch(e){
            emit(OrderFailuer(e.message.toString()));
         } catch (e){
            log(e.toString());
            emit(OrderFailuer('Somthing went wrong'));
         }
      },);
   }

   

   
}