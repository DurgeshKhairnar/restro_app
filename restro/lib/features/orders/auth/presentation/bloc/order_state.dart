
import 'package:equatable/equatable.dart';
import 'package:restro/features/orders/auth/data/model/OrderModel.dart';

class OrderState extends Equatable{
  const OrderState();

  @override
  List<Object> get props => [];
}

class OrderInitial extends OrderState{}

class OrderLoading extends OrderState{}

class OrderSuccess extends OrderState{}

class OrderUpdate extends OrderState{}

class OrderChackIn extends OrderState{}

class OrderFetch extends OrderState{
 final List<OrderModel> orders;
 const OrderFetch(this.orders);
  @override
  List<Object> get props => [orders];
}

class OrderFailuer extends OrderState{
  final String message;
  const OrderFailuer(this.message);

  @override
  List<Object> get props => [message];
}
