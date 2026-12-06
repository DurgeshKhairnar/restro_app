import 'package:equatable/equatable.dart';
import 'package:restro/features/inventory/categories/data/model/categoryModel.dart';

class CategoryState extends Equatable{
  const CategoryState();

  @override
  List<Object?> get props => [];
}

class CategoryInitial extends CategoryState{}

class CategoryLoading extends CategoryState{}

class CategorySuccess extends CategoryState{}

// ignore: must_be_immutable
class CategoryFetch extends CategoryState{
   List<CategoryModel> data = [];
   CategoryFetch(this.data);

     @override
  List<Object?> get props => [data];
}

class CategoryFailuer extends CategoryState{
  final String message;
  const CategoryFailuer(this.message);

   @override
   List<Object?> get props => [message];
}