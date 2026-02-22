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
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bottomNavBgColor.withValues(alpha: 0.9),
        borderRadius: BorderRadius.all(Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: bottomNavBgColor.withValues(alpha: 0.3),
            offset: const Offset(0, 20),
            blurRadius: 20,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildItem(Icons.home, 0),
          _buildItem(Icons.shopping_cart, 1),
        ],
      ),
    );
  }

  Widget _buildItem(IconData icon, int index) {
    final isActive = index == currentIndex;

    return GestureDetector(
      onTap: () => onTap(index),
      child: Icon(icon, color: isActive ? Colors.white : Colors.white54),
    );
  }
}
