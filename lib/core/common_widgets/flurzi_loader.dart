import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:flurzi_market/core/constants/app_colors.dart';

class FlurziLoader extends StatefulWidget {
  final double size;
  final Color? color;
  final String? label; // Optional "Loading..." text

  const FlurziLoader({
    super.key,
    this.size = 64.0,
    this.color,
    this.label,
  });

  @override
  State<FlurziLoader> createState() => _FlurziLoaderState();
}

class _FlurziLoaderState extends State<FlurziLoader> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Color themeColor = widget.color ?? AppColors.primary;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              // 🏛️ OUTER RING: Morphing Square-Circle
              AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Transform.rotate(
                    angle: _controller.value * 2 * math.pi,
                    child: Container(
                      width: widget.size,
                      height: widget.size,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: themeColor.withOpacity(0.15),
                          width: 1.5,
                        ),
                        // Dynamic Morphing Logic
                        borderRadius: BorderRadius.circular(
                          (math.sin(_controller.value * math.pi).abs() * (widget.size / 2.2)),
                        ),
                      ),
                    ),
                  );
                },
              ),

              // 🏛️ INNER CORE: Counter-Rotating Diamond
              AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Transform.rotate(
                    angle: -(_controller.value * 2 * math.pi), // Reverse Rotation
                    child: Container(
                      width: widget.size * 0.4,
                      height: widget.size * 0.4,
                      decoration: BoxDecoration(
                        color: themeColor,
                        // Pulsing radius for organic feel
                        borderRadius: BorderRadius.circular(
                          (math.cos(_controller.value * math.pi).abs() * (widget.size / 8)),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: themeColor.withOpacity(0.3),
                            blurRadius: 15,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),

          // 🏛️ OPTIONAL LABEL: 2026 Minimalist Typography
          if (widget.label != null) ...[
            const SizedBox(height: 20),
            Text(
              widget.label!.toUpperCase(),
              style: TextStyle(
                color: themeColor.withOpacity(0.6),
                fontSize: 10,
                fontWeight: FontWeight.w900,
                letterSpacing: 3.0,
              ),
            ),
          ],
        ],
      ),
    );
  }
}