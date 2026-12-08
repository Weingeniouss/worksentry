// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';

class CommonPadding extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;

  const CommonPadding({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(padding: padding, child: child),
    );
  }
}
