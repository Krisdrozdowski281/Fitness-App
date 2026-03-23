import 'package:flutter/material.dart';

class NeonText extends StatelessWidget {
  final String text;
  final Color glowColor;
  final double fontSize;
  final FontWeight fontWeight;
  final String? fontFamily;
  final TextAlign? textAlign;

  const NeonText(
    this.text, {
    super.key,
    required this.glowColor,
    this.fontSize = 24,
    this.fontWeight = FontWeight.w800,
    this.fontFamily,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: TextStyle(
        color: Colors.white,
        fontSize: fontSize,
        fontWeight: fontWeight,
        fontFamily: fontFamily,
        letterSpacing: 2.0,
        shadows: [
          Shadow(color: glowColor, blurRadius: 10),
          Shadow(color: glowColor, blurRadius: 20),
          Shadow(color: glowColor, blurRadius: 40),
          Shadow(color: glowColor, blurRadius: 80), // Intense outer glow
        ],
      ),
    );
  }
}
