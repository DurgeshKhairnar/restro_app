
import 'package:equatable/equatable.dart';
import 'package:restro/features/inventory/products/data/model/product_model.dart';

class ProductState extends Equatable{
  const ProductState();

  @override
  List<Object> get props => [];
}

class ProductInitial extends ProductState{}

class  ProductLoading extends ProductState{}

class ProductSuccess extends ProductState{

   final List<Product> products;
   const ProductSuccess(this.products);

  @override
  List<Object> get props => [products];

}

class ProductAdded extends ProductState {
  const ProductAdded();

  @override
  List<Object> get props => [];
}

class ProductDelete extends ProductState {
  const ProductDelete();

  @override
  List<Object> get props => [];
}

class ProductUpdate extends ProductState {
  const ProductUpdate();

  @override
  List<Object> get props => [];
}

class  ProductFailure extends ProductState{
  final String message;
  const ProductFailure(this.message);

  @override
  List<Object> get props => [message];

}