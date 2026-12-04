import 'package:equatable/equatable.dart';
import 'package:restro/features/inventory/categories/data/model/categoryModel.dart';

class CategoryEvent extends Equatable{
  const CategoryEvent();

  @override
  List<Object?> get props => [];
}

class AddCategory extends CategoryEvent{
    final CategoryModel data;
    const AddCategory(this.data);

    @override
    List<Object?> get props => [data];
}