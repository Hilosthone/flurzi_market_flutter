import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';

class FlurziTextField extends StatefulWidget {
  final String label;
  final String hint;
  final bool isPassword;
  final TextEditingController? controller;
  final TextInputType keyboardType;
  final IconData? prefixIcon;
  final Widget? suffixIcon; // 🏛️ Custom suffix support
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;
  final FocusNode? focusNode;
  final TextAlign textAlign;
  final int maxLines;
  final bool enabled;

  const FlurziTextField({
    super.key,
    required this.label,
    required this.hint,
    this.isPassword = false,
    this.controller,
    this.keyboardType = TextInputType.text,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.onChanged,
    this.focusNode,
    this.textAlign = TextAlign.start,
    this.maxLines = 1,
    this.enabled = true,
  });

  @override
  State<FlurziTextField> createState() => _FlurziTextFieldState();
}

class _FlurziTextFieldState extends State<FlurziTextField> {
  bool _isFocused = false;

  void _onFocusChange(bool hasFocus) {
    setState(() => _isFocused = hasFocus);
    if (hasFocus) {
      HapticFeedback.selectionClick(); // Premium tactile response
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // --- 🏛️ PREMIUM LABEL ---
        Padding(
          padding: const EdgeInsets.only(left: 4.0, bottom: 10.0),
          child: AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 200),
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w900,
              color: _isFocused ? AppColors.primary : AppColors.textPrimary.withOpacity(0.5),
              letterSpacing: 1.5,
            ),
            child: Text(widget.label.toUpperCase()),
          ),
        ),

        // --- 🏛️ INTERACTIVE INPUT NODE ---
        Focus(
          onFocusChange: _onFocusChange,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              boxShadow: _isFocused
                  ? [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.06),
                  blurRadius: 20,
                  spreadRadius: 5,
                  offset: const Offset(0, 4),
                )
              ]
                  : [],
            ),
            child: TextFormField(
              controller: widget.controller,
              focusNode: widget.focusNode,
              obscureText: widget.isPassword,
              keyboardType: widget.keyboardType,
              validator: widget.validator,
              onChanged: widget.onChanged,
              textAlign: widget.textAlign,
              maxLines: widget.maxLines,
              enabled: widget.enabled,
              cursorColor: AppColors.primary,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 15,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.3,
              ),
              decoration: InputDecoration(
                hintText: widget.hint,
                hintStyle: TextStyle(
                  color: AppColors.textSecondary.withOpacity(0.25),
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                ),
                filled: true,
                fillColor: _isFocused ? Colors.white : AppColors.surface,
                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),

                // --- 🛡️ PREFIX ICON LOGIC ---
                prefixIcon: widget.prefixIcon != null
                    ? Icon(
                  widget.prefixIcon,
                  color: _isFocused ? AppColors.primary : AppColors.textSecondary.withOpacity(0.4),
                  size: 20,
                )
                    : null,

                // --- 👁️ SUFFIX ICON LOGIC ---
                suffixIcon: widget.suffixIcon,

                // --- 🏛️ ELITE BORDER DESIGN ---
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: AppColors.textSecondary.withOpacity(0.08)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: AppColors.primary, width: 1.8),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: Colors.redAccent.withOpacity(0.5), width: 1),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: Colors.redAccent, width: 1.8),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}