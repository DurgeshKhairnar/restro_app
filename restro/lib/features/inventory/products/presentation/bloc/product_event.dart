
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

class DeleteProduct extends ProductEvent{
  final String id;
  const DeleteProduct(this.id);

    @override
  List<Object> get props => [id];
}

class UpdateProduct extends ProductEvent{
  final String id;
  final Product product;
  const UpdateProduct(this.id,this.product);

    @override
  List<Object> get props => [id,product];
}