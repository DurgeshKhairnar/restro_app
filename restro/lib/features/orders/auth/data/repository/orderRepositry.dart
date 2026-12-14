

import 'package:restro/core/network/app_handleError.dart';
import 'package:restro/features/orders/auth/data/datasources/orderDataSource.dart';
import 'package:restro/features/orders/auth/data/model/OrderModel.dart';

class OrderRepositry{
  final OrderDataSource _repo;
  const OrderRepositry(this._repo);

  Future<void>addOrder({required OrderModel data})async{
     try{
         await _repo.addOrder(data:data);
     }catch (e){
        handleError(e);
     }   
  }
  Future<List<OrderModel>?>getOrder()async{
     try{
       return await _repo.getOrder();
     }catch (e){
        handleError(e);
     }
     return null;   
  }
}