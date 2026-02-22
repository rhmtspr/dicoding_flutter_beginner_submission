import 'package:flutter/material.dart';

/// ==============================
/// SHARED PATH BUILDER
Path buildParallelogramPath(Size size, double skew) {
  return Path()
    ..moveTo(0, 0)
    ..lineTo(size.width, 0)
    ..lineTo(size.width, size.height - skew)
    ..lineTo(0, size.height)
    ..close();
}

/// ==============================
/// CLIPPER
class ParallelogramClipper extends CustomClipper<Path> {
  final double skew;

  const ParallelogramClipper({required this.skew});

  @override
  Path getClip(Size size) => buildParallelogramPath(size, skew);

  @override
  bool shouldReclip(covariant ParallelogramClipper oldClipper) {
    return oldClipper.skew != skew;
  }
}

/// ==============================
/// BORDER PAINTER
class ParallelogramBorderPainter extends CustomPainter {
  final double skew;
  final Color borderColor;
  final double strokeWidth;

  const ParallelogramBorderPainter({
    required this.skew,
    this.borderColor = Colors.white10,
    this.strokeWidth = 1.5,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = borderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    final path = buildParallelogramPath(size, skew);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant ParallelogramBorderPainter oldDelegate) {
    return oldDelegate.skew != skew ||
        oldDelegate.borderColor != borderColor ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}

/// ==============================
/// MAIN REUSABLE WIDGET
class Parallelogram extends StatelessWidget {
  final Widget child;
  final double skew;
  final EdgeInsets padding;
  final Gradient? gradient;
  final Color? color;
  final bool showBorder;

  const Parallelogram({
    super.key,
    required this.child,
    this.skew = 30,
    this.padding = const EdgeInsets.all(16),
    this.gradient,
    this.color,
    this.showBorder = true,
  });

  @override
  Widget build(BuildContext context) {
    final decoration = BoxDecoration(
      gradient: gradient,
      color: gradient == null ? color : null,
    );

    return CustomPaint(
      foregroundPainter: showBorder
          ? ParallelogramBorderPainter(skew: skew)
          : null,
      child: ClipPath(
        clipper: ParallelogramClipper(skew: skew),
        child: DecoratedBox(
          decoration: decoration,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}
