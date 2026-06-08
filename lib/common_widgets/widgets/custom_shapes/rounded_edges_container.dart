import 'package:flutter/material.dart';
import 'package:flutter_application_1/feature/shop/screens/home/home_screen.dart';

class RoundedEdgesContainer extends StatelessWidget {
  final Widget child;
  const RoundedEdgesContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: UCustomeRoundEdges(),
      child: child,
    );
  }
}
