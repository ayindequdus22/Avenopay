import 'package:json_annotation/json_annotation.dart';

part 'state_city_model.g.dart';

@JsonSerializable()
class StateModel {
  final String name;
  final List<String> cities;

  StateModel({required this.name, required this.cities});
  factory StateModel.fromJson(Map<String, dynamic> json) => _$StateModelFromJson(json);
  Map<String, dynamic> toJson() => _$StateModelToJson(this);
}