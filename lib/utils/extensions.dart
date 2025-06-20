import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

extension WidgetExtensions on num {
  Widget get sbH => SizedBox(height: toDouble().h);

  Widget get horizontalSpace => SizedBox(width: toDouble().w);

  BorderRadius get rnd => BorderRadius.circular(toDouble().r);

  EdgeInsetsGeometry get padV => EdgeInsets.symmetric(vertical: toDouble().h);

  EdgeInsetsGeometry get padH => EdgeInsets.symmetric(horizontal: toDouble().w);

  EdgeInsetsGeometry get padA => EdgeInsets.all(toDouble().dm);

  EdgeInsetsGeometry pad([
    num left = 0.0,
    num right = 0.0,
    num top = 0.0,
    num bottom = 0.0,
  ]) =>
      EdgeInsets.only(
        left: left.toDouble(),
        right: right.toDouble(),
        top: top.toDouble(),
        bottom: bottom.toDouble(),
      );
}
