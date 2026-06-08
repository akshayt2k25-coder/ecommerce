import 'package:flutter/material.dart';
import 'package:flutter_application_1/common_widgets/widgets/custom_shapes/circular_container.dart';
import 'package:flutter_application_1/utits/constants/colors.dart';
import 'package:iconsax/iconsax.dart';

class UVerticalImageText extends StatelessWidget {
  final String title, image;
  final Color textColor;
  final Color? backGroundColor;
  final VoidCallback onTap;
  const UVerticalImageText({
    super.key,
    required this.title,
    required this.image,
    required this.textColor,
    this.backGroundColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          UcircularContainer(
            height: 56,
            width: 56,
            bgColor: backGroundColor ?? UColors.white,
            child: Icon(
              Iconsax.support4,
              color: Colors.black,
            ),
          ),
          SizedBox(
            width: 50,
            child: Text(
              title,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: Theme.of(context)
                  .textTheme
                  .labelLarge!
                  .apply(color: textColor),
            ),
          )
        ],
      ),
    );
  }
}
