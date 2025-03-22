import 'package:flutter/material.dart';

class ButtonModel {
  String title;
  IconData iconData;
  Function onClick;

  ButtonModel({required this.title, required this.iconData, required this.onClick});
}