import 'package:material_ui/material_ui.dart';
import 'package:worksentry/view/utils/app_icon.dart';

class WorkSentryLogo extends StatelessWidget {
  final double size;

  const WorkSentryLogo({
    super.key,
    this.size = 110,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      AppIcon.logo,
      width: size,
      height: size,
      fit: BoxFit.contain,
    );
  }
}
