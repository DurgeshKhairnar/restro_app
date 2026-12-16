
import 'package:equatable/equatable.dart';
import 'package:restro/features/orders/auth/data/model/OrderModel.dart';

class OrderEvent extends Equatable{
  const OrderEvent();

  @override
  List<Object?> get props => [];
}

class AddOrderEvent extends OrderEvent{
  final OrderModel order;
  const AddOrderEvent(this.order);

  @override
  List<Object?> get props => [];
}

class UpdateOrderEvent extends OrderEvent{
  final OrderModel order;
  final String id;
  const UpdateOrderEvent(this.order,this.id);

  @override
  List<Object?> get props => [order,id];
}

class ChangeStatustOrderEvent extends OrderEvent{
  final String id;

  const ChangeStatustOrderEvent(this.id);
  @override
  List<Object?> get props => [id];
}

class GetOrderEvent extends OrderEvent{}