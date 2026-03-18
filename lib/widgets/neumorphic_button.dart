import 'package:flutter/material.dart';

class NeumorphicButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final Color? textColor;
  final bool isWide;
  final double fontSize;

  const NeumorphicButton({
    super.key,
    required this.text,
    required this.onTap,
    this.textColor,
    this.isWide = false,
    this.fontSize = 24,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: isWide ? 170 : 75,
        height: 75,
        decoration: BoxDecoration(
          color: const Color(0xFFE6EEF8),
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: Colors.white,
              offset: Offset(-6, -6),
              blurRadius: 12,
            ),
            BoxShadow(
              color: Color(0xFFB7C4D6),
              offset: Offset(6, 6),
              blurRadius: 12,
            ),
          ],
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.w600,
              color: textColor ?? const Color(0xFF5C677D),
            ),
          ),
        ),
      ),
    );
  }
}