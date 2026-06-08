import 'package:flutter/material.dart';
import 'package:flutter_application_1/utits/constants/colors.dart';
import 'package:flutter_application_1/utits/helpers/device_helpers.dart';

class UcircularContainer extends StatelessWidget {
  final double height, width, radius;
  final Color bgColor;
  final EdgeInsetsGeometry? padding, margin;
  final Widget? child;
  const UcircularContainer({
    super.key,
    this.height = 400,
    this.width = 400,
    this.radius = 500,
    this.bgColor = UColors.white,
    this.padding,
    this.margin,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        color: bgColor,
      ),
      child: child,
    );
  }
}
