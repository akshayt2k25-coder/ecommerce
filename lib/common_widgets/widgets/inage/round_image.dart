import 'package:flutter/material.dart';
import 'package:flutter_application_1/utits/constants/sizes.dart';

class URoundedImage extends StatelessWidget {
  const URoundedImage({
    super.key,
    this.width,
    this.height,
    required this.imageUrl,
    this.applyImageRadius = true,
    this.border,
    this.backGroundColor,
    this.fit = BoxFit.contain,
    this.padding,
    this.isNetworkImage = true,
    this.onPressed,
    this.borderradius = USizes.md,
  });
  final double? width, height;
  final String imageUrl;
  final bool applyImageRadius;
  final BoxBorder? border;
  final Color? backGroundColor;
  final BoxFit? fit;
  final EdgeInsetsGeometry? padding;
  final bool isNetworkImage;
  final VoidCallback? onPressed;
  final double borderradius;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
            border: border,
            color: backGroundColor,
            borderRadius: applyImageRadius
                ? BorderRadius.circular(borderradius)
                : BorderRadius.zero),
        child: ClipRRect(
          borderRadius: applyImageRadius
              ? BorderRadius.circular(borderradius)
              : BorderRadius.zero,
          child: Image(
              fit: fit,
              image: NetworkImage(
                imageUrl,
              )),
        ),
      ),
    );
  }
}
