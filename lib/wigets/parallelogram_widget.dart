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

class SmallBottomSkewClipper extends CustomClipper<Path> {
  final double skew;

  SmallBottomSkewClipper({this.skew = 30});

  @override
  Path getClip(Size size) {
    final path = Path()
      ..moveTo(0, 20)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height - skew)
      ..lineTo(0, size.height)
      ..close();

    return path;
  }

  @override
  bool shouldReclip(covariant SmallBottomSkewClipper oldClipper) {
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

class SmallParallelogramWidget extends StatelessWidget {
  final Widget child;

  const SmallParallelogramWidget({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final surface = theme.colorScheme.surface;

    return ClipPath(
      clipper: SmallBottomSkewClipper(),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF2C2C32), // Lighter top-left
              Color(0xFF141416),
            ],
          ),
          color: surface.withValues(alpha: 0.6),
          border: Border.all(color: Colors.white10),
          borderRadius: BorderRadius.all(Radius.circular(24)),
          boxShadow: [
            BoxShadow(
              color: surface.withValues(alpha: 0.3),
              offset: const Offset(0, 20),
              blurRadius: 20,
            ),
          ],
        ),
        padding: const EdgeInsets.all(18), // The color of the parallelogram
        child: child,
      ),
    );
  }
}

class SkewBorderPainter extends CustomPainter {
  final double skew;

  SkewBorderPainter({this.skew = 30});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors
          .white10 // Your border color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5; // Your border thickness

    // Use the exact same path logic as your clipper
    final path = Path()
      ..moveTo(0, 20)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height - skew)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant SkewBorderPainter oldDelegate) =>
      oldDelegate.skew != skew;
}
