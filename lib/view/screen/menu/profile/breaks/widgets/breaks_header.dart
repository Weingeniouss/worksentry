// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_header.dart';

class BreaksHeader extends StatelessWidget {
  const BreaksHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const CommonHeader(
      title: AppString.breaksTitle,
      showBackButton: true,
    );
  }
}
