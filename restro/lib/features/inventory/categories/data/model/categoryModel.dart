
class CategoryModel{
  final String? id;
  final String categoryImage;
  final String categoryName;

  const CategoryModel({required this.categoryName,required this.categoryImage,  this.id});

  factory CategoryModel.fromJson(Map<String,dynamic> json){
    return CategoryModel(
      id: json['_id'] as String,
      categoryImage:json['categoryImage'] as String,
      categoryName:json['categoryName'] as String
    );
  }


}