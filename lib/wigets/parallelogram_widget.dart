import 'package:flutter/material.dart';

class ParallelogramClipper extends CustomClipper<Path> {
  final double skew;

  ParallelogramClipper({this.skew = 30});

  @override
  Path getClip(Size size) {
    Path path = Path();
    double skewOffset = 20.0; // Adjust this value to control the skew amount

    // Define the parallelogram vertices:
    path.moveTo(skewOffset, 0.0); // Top-left point (shifted right)
    path.lineTo(size.width, 0.0); // Top-right point
    path.lineTo(
      size.width - skewOffset,
      size.height,
    ); // Bottom-right point (shifted left)
    path.lineTo(0.0, size.height); // Bottom-left point
    path.close(); // Connect back to the start

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class ParallelogramClipperWidget extends StatelessWidget {
  const ParallelogramClipperWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: ParallelogramClipper(),
      child: Container(
        width: 200,
        height: 100,
        color: Colors.green, // The color of the parallelogram
        child: Center(
          child: Text(
            'Clipped Parallelogram',
            style: TextStyle(color: Colors.white, fontSize: 16),
          ),
        ),
      ),
    );
  }
}
