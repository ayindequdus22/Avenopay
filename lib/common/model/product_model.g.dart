// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductResponse _$ProductResponseFromJson(Map<String, dynamic> json) =>
    ProductResponse(
      data: ProductData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ProductResponseToJson(ProductResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

SingleProductResponseModel _$SingleProductResponseModelFromJson(
        Map<String, dynamic> json) =>
    SingleProductResponseModel(
      data: ProductDataResponseModel.fromJson(
          json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SingleProductResponseModelToJson(
        SingleProductResponseModel instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

ProductDataResponseModel _$ProductDataResponseModelFromJson(
        Map<String, dynamic> json) =>
    ProductDataResponseModel(
      media: Media.fromJson(json['media'] as Map<String, dynamic>),
      id: json['_id'] as String,
      productId: json['productId'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      storeId: json['storeId'] as String,
      store: json['store'] == null
          ? null
          : Store.fromJson(json['store'] as Map<String, dynamic>),
      category: json['category'] as String,
      subcategory: (json['subcategory'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      tags: (json['tags'] as List<dynamic>).map((e) => e as String).toList(),
      createdAt: json['createdAt'] as String,
      isNegotiable: json['isNegotiable'] as bool,
      views: (json['views'] as num).toInt(),
    );

Map<String, dynamic> _$ProductDataResponseModelToJson(
        ProductDataResponseModel instance) =>
    <String, dynamic>{
      'media': instance.media,
      '_id': instance.id,
      'productId': instance.productId,
      'title': instance.title,
      'description': instance.description,
      'price': instance.price,
      'storeId': instance.storeId,
      'store': instance.store,
      'category': instance.category,
      'subcategory': instance.subcategory,
      'tags': instance.tags,
      'createdAt': instance.createdAt,
      'isNegotiable': instance.isNegotiable,
      'views': instance.views,
    };

Media _$MediaFromJson(Map<String, dynamic> json) => Media(
      images:
          (json['images'] as List<dynamic>).map((e) => e as String).toList(),
      video: json['video'] as String?,
    );

Map<String, dynamic> _$MediaToJson(Media instance) => <String, dynamic>{
      'images': instance.images,
      'video': instance.video,
    };

Store _$StoreFromJson(Map<String, dynamic> json) => Store(
      location: Location.fromJson(json['location'] as Map<String, dynamic>),
      id: json['_id'] as String,
      storeId: json['storeId'] as String,
      name: json['name'] as String,
      customLink: json['customLink'] as String,
      phone: json['phone'] as String,
      storeImage: json['storeImage'] as String?,
      isPremium: json['isPremium'] as bool,
    );

Map<String, dynamic> _$StoreToJson(Store instance) => <String, dynamic>{
      'location': instance.location,
      '_id': instance.id,
      'storeId': instance.storeId,
      'name': instance.name,
      'customLink': instance.customLink,
      'phone': instance.phone,
      'storeImage': instance.storeImage,
      'isPremium': instance.isPremium,
    };

Location _$LocationFromJson(Map<String, dynamic> json) => Location(
      country: json['country'] as String,
      state: json['state'] as String,
      city: json['city'] as String,
      zipcode: json['zipcode'] as String?,
    );

Map<String, dynamic> _$LocationToJson(Location instance) => <String, dynamic>{
      'country': instance.country,
      'state': instance.state,
      'city': instance.city,
      'zipcode': instance.zipcode,
    };

ProductData _$ProductDataFromJson(Map<String, dynamic> json) => ProductData(
      products: (json['products'] as List<dynamic>)
          .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ProductDataToJson(ProductData instance) =>
    <String, dynamic>{
      'products': instance.products,
    };

ProductModel _$ProductModelFromJson(Map<String, dynamic> json) => ProductModel(
      productId: json['productId'] as String,
      title: json['title'] as String,
      price: (json['price'] as num).toInt(),
      category: json['category'] as String,
      location: json['location'] as String?,
      isNegotiable: json['isNegotiable'] as bool,
      featuredImage: json['featuredImage'] as String,
      recommendationNo: (json['recommendationNo'] as num).toInt(),
    );

Map<String, dynamic> _$ProductModelToJson(ProductModel instance) =>
    <String, dynamic>{
      'productId': instance.productId,
      'title': instance.title,
      'price': instance.price,
      'category': instance.category,
      'isNegotiable': instance.isNegotiable,
      'location': instance.location,
      'featuredImage': instance.featuredImage,
      'recommendationNo': instance.recommendationNo,
    };
