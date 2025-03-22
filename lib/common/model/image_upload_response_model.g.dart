// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'image_upload_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ImageUploadResponseModel _$ImageUploadResponseModelFromJson(
        Map<String, dynamic> json) =>
    ImageUploadResponseModel(
      data: URL.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ImageUploadResponseModelToJson(
        ImageUploadResponseModel instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

URL _$URLFromJson(Map<String, dynamic> json) => URL(
      url: json['url'] as String,
    );

Map<String, dynamic> _$URLToJson(URL instance) => <String, dynamic>{
      'url': instance.url,
    };
