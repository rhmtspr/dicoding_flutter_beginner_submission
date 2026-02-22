import 'package:flutter/material.dart';

class BottomSkewClipper extends CustomClipper<Path> {
  final double skew;

  BottomSkewClipper({this.skew = 30});

  @override
  Path getClip(Size size) {
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height - skew)
      ..lineTo(0, size.height)
      ..close();

    return path;
  }

  @override
  bool shouldReclip(covariant BottomSkewClipper oldClipper) {
    return oldClipper.skew != skew;
  }
}

class ParallelogramClipperWidget extends StatelessWidget {
  final Widget child;

  const ParallelogramClipperWidget({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: BottomSkewClipper(),
      child: Container(
        width: double.infinity,
        height: 260,
        color: Colors.green, // The color of the parallelogram
        child: child,
      ),
    );
  }
}

class SmallBottomSkewClipper extends CustomClipper<Path> {
  final double skew;
  final double radius;

  SmallBottomSkewClipper({this.skew = 30, this.radius = 12});

  @override
  Path getClip(Size size) {
    final r = radius;

    final path = Path()
      ..moveTo(r, 20) // start slightly right (top-left rounding)
      // TOP LINE
      ..lineTo(size.width - r, 0)
      ..quadraticBezierTo(size.width, 0, size.width, r)
      // RIGHT SIDE
      ..lineTo(size.width, size.height - skew - r)
      ..quadraticBezierTo(
        size.width,
        size.height - skew,
        size.width - r,
        size.height - skew,
      )
      // BOTTOM SKEW
      ..lineTo(r, size.height - r)
      ..quadraticBezierTo(0, size.height, 0, size.height - r)
      // LEFT SIDE
      ..lineTo(0, 10 + r)
      ..quadraticBezierTo(0, 20, r, 20)
      ..close();

    return path;
  }

  @override
  bool shouldReclip(covariant SmallBottomSkewClipper oldClipper) =>
      oldClipper.skew != skew || oldClipper.radius != radius;
}

class SmallSkewBorderPainter extends CustomPainter {
  final double skew;
  final double radius;

  SmallSkewBorderPainter({this.skew = 30, this.radius = 12});

  @override
  void paint(Canvas canvas, Size size) {
    final r = radius;

    final paint = Paint()
      ..color = Colors.white10
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final path = Path()
      ..moveTo(r, 20)
      ..lineTo(size.width - r, 0)
      ..quadraticBezierTo(size.width, 0, size.width, r)
      ..lineTo(size.width, size.height - skew - r)
      ..quadraticBezierTo(
        size.width,
        size.height - skew,
        size.width - r,
        size.height - skew,
      )
      ..lineTo(r, size.height - r)
      ..quadraticBezierTo(0, size.height, 0, size.height - r)
      ..lineTo(0, 20 + r)
      ..quadraticBezierTo(0, 20, r, 20)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant SmallSkewBorderPainter oldDelegate) =>
      oldDelegate.skew != skew || oldDelegate.radius != radius;
}

class SmallParallelogramWidget extends StatelessWidget {
  final Widget child;
  final double skew = 30;
  final double radius = 12;

  const SmallParallelogramWidget({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    // final theme = Theme.of(context);
    // final surface = theme.colorScheme.surface;

    return CustomPaint(
      foregroundPainter: SmallSkewBorderPainter(skew: skew),
      child: ClipPath(
        clipper: SmallBottomSkewClipper(skew: skew, radius: radius),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF2C2C32), Color(0xFF141416)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          padding: const EdgeInsets.all(18),
          child: child,
        ),
      ),
    );
  }
}

Path buildParallelogramPath(Size size, double skew, double radius) {
  final path = Path();

  path.moveTo(0, 0);
  path.lineTo(size.width, 0);
  path.lineTo(size.width, size.height - skew);
  path.lineTo(0, size.height);
  path.close();

  return path;
}
