
import 'package:equatable/equatable.dart';
import 'package:restro/features/inventory/products/data/model/product_model.dart';

class ProductEvent extends Equatable{
  const ProductEvent();

  @override
  List<Object> get props => [];
}



class LoadedProduct extends ProductEvent{}

class AddProduct extends ProductEvent{
  final Product product;
  const AddProduct(this.product);

    @override
  List<Object> get props => [product];
}