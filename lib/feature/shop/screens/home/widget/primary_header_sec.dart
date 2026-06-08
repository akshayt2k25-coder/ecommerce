import 'package:flutter/material.dart';
import 'package:flutter_application_1/common_widgets/widgets/custom_shapes/circular_container.dart';
import 'package:flutter_application_1/common_widgets/widgets/custom_shapes/rounded_edges_container.dart';
import 'package:flutter_application_1/utits/constants/colors.dart';
import 'package:flutter_application_1/utits/constants/sizes.dart';
import 'package:flutter_application_1/utits/helpers/device_helpers.dart';

class UPrimaryHeaderContainer extends StatelessWidget {
  final Widget child;
  const UPrimaryHeaderContainer({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return RoundedEdgesContainer(
      child: Container(
        color: UColors.primary,
        height: USizes.PrimaryHeaderHeight,
        // width: 400,
        child: Stack(
          children: [
            Positioned(
                top: -120,
                right: -210,
                child: UcircularContainer(
                  height: USizes.PrimaryHeaderHeight,
                  width: USizes.PrimaryHeaderHeight,
                  bgColor: UColors.white.withOpacity(.1),
                )),
            Positioned(
              top: 90,
              right: -250,
              child: UcircularContainer(
                height: USizes.PrimaryHeaderHeight,
                width: USizes.PrimaryHeaderHeight,
                bgColor: UColors.white.withOpacity(.1),
              ),
            ),
            child
          ],
        ),
      ),
    );
  }
}
