import 'package:flutter/widgets.dart';
import 'package:flutter_application_1/utits/constants/colors.dart';

class UShadow {
  UShadow._();
  static List<BoxShadow> searchBarShadow = [
    BoxShadow(
        color: UColors.black.withValues(alpha: .1),
        spreadRadius: 2,
        blurRadius: 4)
  ];
}
