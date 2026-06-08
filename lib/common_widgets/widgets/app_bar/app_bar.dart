import 'package:flutter/material.dart';
import 'package:flutter_application_1/utits/constants/colors.dart';
import 'package:flutter_application_1/utits/helpers/device_helpers.dart';
import 'package:flutter_application_1/utits/helpers/helper_functions.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class UAppBAr extends StatelessWidget implements PreferredSizeWidget {
  const UAppBAr(
      {super.key,
      this.title,
      this.showBackAction = false,
      this.leadingIcon,
      this.action,
      this.leadingIconPressed});
  final Widget? title;
  final bool showBackAction;
  final IconData? leadingIcon;
  final List<Widget>? action;
  final VoidCallback? leadingIconPressed;

  @override
  Widget build(BuildContext context) {
    final isdark = UHelperFunctions.isDarkMode(context);
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: AppBar(
        automaticallyImplyLeading: false,
        title: title ?? null,
        leading: showBackAction
            ? IconButton(
                onPressed: () {
                  Get.back();
                },
                icon: Icon(
                  Iconsax.arrow_left,
                  color: isdark ? UColors.white : UColors.black,
                ))
            : leadingIcon != null
                ? IconButton(
                    onPressed: leadingIconPressed,
                    icon: Icon(leadingIcon,
                        color: isdark ? UColors.white : UColors.black))
                : null,
        actions: action,
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(UDeviceHelper.getAppBarHeight());
}
