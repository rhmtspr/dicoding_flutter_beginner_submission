import 'package:flutter/material.dart';

const Color bottomNavBgColor = Color(0xff17203a);

class CustomBottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final surface = theme.colorScheme.surface;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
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
        // boxShadow: [
        //   BoxShadow(
        //     color: surface.withValues(alpha: 0.3),
        //     offset: const Offset(0, 20),
        //     blurRadius: 20,
        //   ),
        // ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildItem(Icons.home, 0, primary),
          _buildItem(Icons.shopping_cart, 1, primary),
        ],
      ),
    );
  }

  Widget _buildItem(IconData icon, int index, Color activeColor) {
    final isActive = index == currentIndex;

    return GestureDetector(
      onTap: () => onTap(index),
      child: Icon(icon, color: isActive ? activeColor : Colors.white54),
    );
  }
}
