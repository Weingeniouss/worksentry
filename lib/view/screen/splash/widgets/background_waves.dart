import 'package:material_ui/material_ui.dart';
import 'package:worksentry/view/utils/app_image.dart';

class BackgroundWaves extends StatelessWidget {
  const BackgroundWaves({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Image.asset(
        AppImage.splashBackground,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return CustomPaint(painter: _BackgroundWavesPainter());
        },
      ),
    );
  }
}

class _BackgroundWavesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    // Top-right Outer Wave
    final Path topRightOuterPath = Path()
      ..moveTo(w * 0.40, 0)
      ..cubicTo(w * 0.55, h * 0.08, w * 0.75, h * 0.16, w, h * 0.22)
      ..lineTo(w, 0)
      ..close();

    final Paint topRightOuterPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFFE0E7FF), Color(0xFFC7D2FE)],
      ).createShader(Rect.fromLTWH(w * 0.4, 0, w * 0.6, h * 0.22))
      ..style = PaintingStyle.fill;

    canvas.drawPath(topRightOuterPath, topRightOuterPaint);

    // Top-right Inner Wave
    final Path topRightInnerPath = Path()
      ..moveTo(w * 0.48, 0)
      ..cubicTo(w * 0.60, h * 0.06, w * 0.72, h * 0.13, w, h * 0.17)
      ..lineTo(w, 0)
      ..close();

    final Paint topRightInnerPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomRight,
        colors: [Color(0xFFA5B4FC), Color(0xFF818CF8)],
      ).createShader(Rect.fromLTWH(w * 0.48, 0, w * 0.52, h * 0.17))
      ..style = PaintingStyle.fill;

    canvas.drawPath(topRightInnerPath, topRightInnerPaint);

    // Bottom-left Outer Wave
    final Path bottomLeftOuterPath = Path()
      ..moveTo(0, h * 0.72)
      ..cubicTo(w * 0.25, h * 0.80, w * 0.60, h * 0.92, w * 0.95, h)
      ..lineTo(0, h)
      ..close();

    final Paint bottomLeftOuterPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFFE0E7FF), Color(0xFFC7D2FE)],
      ).createShader(Rect.fromLTWH(0, h * 0.72, w * 0.95, h * 0.28))
      ..style = PaintingStyle.fill;

    canvas.drawPath(bottomLeftOuterPath, bottomLeftOuterPaint);

    // Bottom-left Inner Wave
    final Path bottomLeftMediumPath = Path()
      ..moveTo(0, h * 0.80)
      ..cubicTo(w * 0.20, h * 0.86, w * 0.45, h * 0.94, w * 0.68, h)
      ..lineTo(0, h)
      ..close();

    final Paint bottomLeftMediumPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFFA5B4FC), Color(0xFF818CF8)],
      ).createShader(Rect.fromLTWH(0, h * 0.80, w * 0.68, h * 0.20))
      ..style = PaintingStyle.fill;

    canvas.drawPath(bottomLeftMediumPath, bottomLeftMediumPaint);

    // Bottom-left Deep Core Wave
    final Path bottomLeftCorePath = Path()
      ..moveTo(0, h * 0.88)
      ..cubicTo(w * 0.15, h * 0.91, w * 0.35, h * 0.96, w * 0.48, h)
      ..lineTo(0, h)
      ..close();

    final Paint bottomLeftCorePaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topRight,
        end: Alignment.bottomLeft,
        colors: [Color(0xFF818CF8), Color(0xFF6366F1)],
      ).createShader(Rect.fromLTWH(0, h * 0.88, w * 0.48, h * 0.12))
      ..style = PaintingStyle.fill;

    canvas.drawPath(bottomLeftCorePath, bottomLeftCorePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
