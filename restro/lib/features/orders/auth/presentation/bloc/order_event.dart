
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


class GetOrderEvent extends OrderEvent{}