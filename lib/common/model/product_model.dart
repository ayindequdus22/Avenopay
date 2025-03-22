import 'package:json_annotation/json_annotation.dart';

part 'product_model.g.dart';

@JsonSerializable()
class ProductResponse {
  final ProductData data;

  const ProductResponse({
    required this.data,
  });

  factory ProductResponse.fromJson(Map<String, dynamic> json) => _$ProductResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ProductResponseToJson(this);
}

@JsonSerializable()
class SingleProductResponseModel {
  final ProductDataResponseModel data;

  SingleProductResponseModel({
    required this.data,
  });

  factory SingleProductResponseModel.fromJson(Map<String, dynamic> json) => 
      _$SingleProductResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$SingleProductResponseModelToJson(this);
}

@JsonSerializable()
class ProductDataResponseModel {
  final Media media;
  @JsonKey(name: '_id')
  final String id;
  final String productId;
  final String title;
  final String description;
  final double price;
  final String storeId;
  final Store? store;
  final String category;
  final List<String> subcategory;
  final List<String> tags;
  final String createdAt;
  final bool isNegotiable;
  final int views;

  ProductDataResponseModel({
    required this.media,
    required this.id,
    required this.productId,
    required this.title,
    required this.description,
    required this.price,
    required this.storeId,
    this.store,
    required this.category,
    required this.subcategory,
    required this.tags,
    required this.createdAt,
    required this.isNegotiable,
    required this.views,
  });

  factory ProductDataResponseModel.fromJson(Map<String, dynamic> json) => _$ProductDataResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductDataResponseModelToJson(this);
}

@JsonSerializable()
class Media {
  final List<String> images;
  final String? video;

  Media({
    required this.images,
    this.video,
  });

  factory Media.fromJson(Map<String, dynamic> json) => _$MediaFromJson(json);

  Map<String, dynamic> toJson() => _$MediaToJson(this);
}

@JsonSerializable()
class Store {
  final Location location;
  @JsonKey(name: '_id')
  final String id;
  final String storeId;
  final String name;
  final String customLink;
  final String phone;
  final String? storeImage;
  final bool isPremium;

  Store({
    required this.location,
    required this.id,
    required this.storeId,
    required this.name,
    required this.customLink,
    required this.phone,
    this.storeImage,
    required this.isPremium,
  });

  factory Store.fromJson(Map<String, dynamic> json) => _$StoreFromJson(json);

  Map<String, dynamic> toJson() => _$StoreToJson(this);
}

@JsonSerializable()
class Location {
  final String country;
  final String state;
  final String city;
  final String? zipcode;

  Location({
    required this.country,
    required this.state,
    required this.city,
    this.zipcode,
  });

  factory Location.fromJson(Map<String, dynamic> json) => _$LocationFromJson(json);

  Map<String, dynamic> toJson() => _$LocationToJson(this);
}

@JsonSerializable()
class ProductData {
  final List<ProductModel> products;

  const ProductData({
    required this.products,
  });

  factory ProductData.fromJson(Map<String, dynamic> json) => _$ProductDataFromJson(json);

  Map<String, dynamic> toJson() => _$ProductDataToJson(this);
}

@JsonSerializable()
class ProductModel {
  final String productId;
  final String title;
  final int price;
  final String category;
  final bool isNegotiable;
  final String? location;
  final String featuredImage;
  final int recommendationNo;

  const ProductModel({
    required this.productId,
    required this.title,
    required this.price,
    required this.category,
    this.location,
    required this.isNegotiable,
    required this.featuredImage,
    required this.recommendationNo,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => _$ProductModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductModelToJson(this);
}
