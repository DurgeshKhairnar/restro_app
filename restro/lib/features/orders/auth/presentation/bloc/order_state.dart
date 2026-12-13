
import 'package:equatable/equatable.dart';

class OrderState extends Equatable{
  const OrderState();

  @override
  List<Object> get props => [];
}

class OrderInitial extends OrderState{}

class OrderLoading extends OrderState{}

class OrderFailuer extends OrderState{
  final String message;
  const OrderFailuer(this.message);

  @override
  List<Object> get props => [message];
}
