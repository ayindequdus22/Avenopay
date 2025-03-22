import 'package:json_annotation/json_annotation.dart';

part 'image_upload_response_model.g.dart';

@JsonSerializable()
class ImageUploadResponseModel {
  final URL data;
  ImageUploadResponseModel({required this.data});

  factory ImageUploadResponseModel.fromJson(Map<String, dynamic> json) => _$ImageUploadResponseModelFromJson(json);
  Map<String, dynamic> toJson() => _$ImageUploadResponseModelToJson(this);
}

@JsonSerializable()
class URL {
  final String url;
  URL({required this.url});

  factory URL.fromJson(Map<String, dynamic> json) => _$URLFromJson(json);
  Map<String, dynamic> toJson() => _$URLToJson(this);
}
