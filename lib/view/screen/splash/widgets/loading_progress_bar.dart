import 'package:material_ui/material_ui.dart';
import 'package:worksentry/view/utils/app_color.dart';

class LoadingProgressBar extends StatelessWidget {
  final double progress;
  final double width;
  final double height;

  const LoadingProgressBar({
    super.key,
    required this.progress,
    this.width = 140.0,
    this.height = 4.5,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColor.progressTrack,
        borderRadius: BorderRadius.circular(height / 2),
      ),
      child: progressbar(progress, height),
    );
  }
}

Widget progressbar(dynamic progress, double height) {
  return Stack(
    children: [
      FractionallySizedBox(
        alignment: Alignment.centerLeft,
        widthFactor: progress.clamp(0.0, 1.0),
        child: Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColor.progressFillStart, AppColor.progressFillEnd],
            ),
            borderRadius: BorderRadius.circular(height / 2),
          ),
        ),
      ),
    ],
  );
}
