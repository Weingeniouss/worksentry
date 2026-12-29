// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:worksentry/view/utils/app_color.dart';

class CommonSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  final Color? activeColor;
  final double scale;

  const CommonSwitch({
    super.key,
    required this.value,
    required this.onChanged,
    this.activeColor,
    this.scale = 0.75,
  });

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: scale,
      alignment: Alignment.centerRight,
      child: Switch(
        value: value,
        activeColor: activeColor ?? AppColor.primaryButton,
        onChanged: onChanged,
      ),
    );
  }
}
