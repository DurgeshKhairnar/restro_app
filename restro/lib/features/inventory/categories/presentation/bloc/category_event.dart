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

class FetchCategory extends CategoryEvent{}

class UpdateCategory extends CategoryEvent{
  final String id;
  final CategoryModel data;

  const UpdateCategory(this.id,this.data);

  @override
   List<Object?> get props => [id,data];

}

class DeleteCategory extends CategoryEvent{
    final String id;
    const DeleteCategory(this.id);

    @override
    List<Object?> get props => [id];
}
