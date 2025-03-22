import 'package:json_annotation/json_annotation.dart';

part 'category_model.g.dart';

@JsonSerializable()
class CategoryResponseModel {
  final Data data;

  CategoryResponseModel({
    required this.data,
  });

  factory CategoryResponseModel.fromJson(Map<String, dynamic> json) => _$CategoryResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryResponseModelToJson(this);
}

@JsonSerializable()
class Data {
  final List<CategoryModel> categories;

  Data({
    required this.categories,
  });

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable()
class CategoryModel {
  @JsonKey(name: '_id')
  final String id;
  final String categoryId;
  final String name;
  final String? image;
  final List<Subcategory>? subcategories;
  CategoryModel({
    required this.id,
    required this.categoryId,
    required this.name,
    this.image,
    this.subcategories,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) => _$CategoryModelFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryModelToJson(this);
}

@JsonSerializable()
class Subcategory {
  @JsonKey(name: '_id')
  final String id;
  final String subcategoryId;
  final String name;
  final String? image;
  final List<Subcategory>? subcategories;

  Subcategory({
    required this.id,
    required this.subcategoryId,
    required this.name,
    this.image,
    this.subcategories,
  });

  factory Subcategory.fromJson(Map<String, dynamic> json) => _$SubcategoryFromJson(json);

  Map<String, dynamic> toJson() => _$SubcategoryToJson(this);
}
