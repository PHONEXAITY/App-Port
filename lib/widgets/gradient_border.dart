import 'package:flutter/material.dart';

class GradientOutlineButton extends StatelessWidget {
  final Widget child;
  final VoidCallback onPressed;
  final double borderRadius;
  final double borderWidth;
  final EdgeInsets padding;

  const GradientOutlineButton({
    super.key,
    required this.child,
    required this.onPressed,
    this.borderRadius = 12,
    this.borderWidth = 2,
    this.padding = const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: ButtonStyle(
        padding: WidgetStateProperty.all(padding),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),
        side: WidgetStateProperty.all(
          BorderSide(
            width: borderWidth,
            color: Color(0xFF5DBFBB), // set transparent, we'll override with gradient
          ),
        ),
      ),
      onPressed: onPressed,
      child: ShaderMask(
        shaderCallback: (Rect bounds) {
          return const LinearGradient(
            colors: [Color(0xFF5CD0C6), Color(0xFF2F6A65)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ).createShader(bounds);
        },
        child: child,
      ),
    );
  }
}
