import 'package:flutter/material.dart';
import 'package:jecpoapp/core/themes/app_color.dart';
class DashedVerticalLine extends StatelessWidget {
  final Color? color;
  final EdgeInsetsGeometry? margin;

  const DashedVerticalLine({super.key,  this.color,this.margin});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        // height: height,
        margin: margin,
        width: 1,
        child: CustomPaint(
          painter: DashedLinePainter(
            color: color ?? AppColors.grayDFDFDF,
            dashHeight: 5,
            dashSpace: 3,
          ),
        ),
      ),
    );
  }
}

class DashedLinePainter extends CustomPainter {
  final double dashHeight;
  final double dashSpace;
  final Color color;

  DashedLinePainter({
    this.dashHeight = 5,
    this.dashSpace = 3,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1;

    double startY = 0;
    while (startY < size.height) {
      canvas.drawLine(
        Offset(0, startY),
        Offset(0, startY + dashHeight),
        paint,
      );
      startY += dashHeight + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
