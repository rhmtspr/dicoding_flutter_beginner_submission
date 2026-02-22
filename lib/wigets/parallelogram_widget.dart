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
    return ClipPath(
      clipper: SmallBottomSkewClipper(),
      child: Container(
        padding: const EdgeInsets.all(18),
        color: Colors.blueAccent, // The color of the parallelogram
        child: child,
      ),
    );
  }
}
