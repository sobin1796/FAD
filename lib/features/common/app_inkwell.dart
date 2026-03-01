import 'package:flutter/material.dart';

class AppInkwell extends StatelessWidget {
  const AppInkwell({
    required this.child, super.key,
    this.padding = 8,
    this.onTap,
  });
  final Widget child;
  final double padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      highlightColor: Colors.transparent,
      splashFactory: NoSplash.splashFactory,
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.all(padding),
        child: child,
      ),
    );
  }
}
