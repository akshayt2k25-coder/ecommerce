import 'package:flutter/material.dart';
import 'package:flutter_application_1/utits/constants/sizes.dart';
import 'package:flutter_application_1/utits/constants/texts.dart';

class ULoginHeader extends StatelessWidget {
  const ULoginHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          Utexts.loginTitle,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        SizedBox(
          height: USizes.sm,
        ),
        Text(
          Utexts.loginSubTitle,
          style: Theme.of(context).textTheme.bodySmall,
        )
      ],
    );
  }
}
