import 'package:flutter/material.dart';

class FlurziLogo extends StatelessWidget {
  final double height;
  final bool hasGlow;

  const FlurziLogo({
    super.key,
    this.height = 120,
    this.hasGlow = true
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: hasGlow ? [
          BoxShadow(
            color: const Color(0xFF00C8FF).withOpacity(0.2),
            blurRadius: 40,
            spreadRadius: 2,
          ),
        ] : null,
      ),
      child: Image.asset(
        'assets/images/flurzi_logo.png',
        fit: BoxFit.contain,
        // Using filterQuality for that sharp, professional look
        filterQuality: FilterQuality.high,
      ),
    );
  }
}