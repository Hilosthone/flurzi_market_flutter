import 'dart:ui';
import 'package:flutter/material.dart';
import 'flurzi_loader.dart';

class FlurziOverlay extends StatelessWidget {
  final String? message;
  const FlurziOverlay({super.key, this.message});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Stack(
        children: [
          // 2026 Glassmorphic Blur
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
            child: Container(
              color: Colors.white.withOpacity(0.05),
            ),
          ),
          FlurziLoader(
            label: message ?? "Syncing Engine",
          ),
        ],
      ),
    );
  }
}