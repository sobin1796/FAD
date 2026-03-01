import 'package:flutter/material.dart';

class AppBottomSpacing extends StatelessWidget {
  const AppBottomSpacing({
    super.key,
    this.height = 50,
  });
  final double height;
  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).viewPadding.bottom;

    return SizedBox(height: bottomPadding + height);
  }
}
