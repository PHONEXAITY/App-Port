import 'package:flutter/material.dart';

class SocialButton extends StatelessWidget {
  final String icon;
  final VoidCallback onTap;

  const SocialButton({
    Key? key,
    required this.icon,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: const Color(0xFFE0E0E0),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child: _buildIcon(),
        ),
      ),
    );
  }

  Widget _buildIcon() {
    // ใช้ Icon แทนรูปภาพชั่วคราว
    // คุณสามารถแทนที่ด้วย Image.asset(icon) เมื่อมีรูปภาพจริง
    if (icon.contains('google')) {
      return const Icon(
        Icons.g_mobiledata,
        size: 32,
        color: Color(0xFFDB4437),
      );
    } else if (icon.contains('apple')) {
      return const Icon(
        Icons.apple,
        size: 28,
        color: Color(0xFF000000),
      );
    } else if (icon.contains('facebook')) {
      return const Icon(
        Icons.facebook,
        size: 28,
        color: Color(0xFF1877F2),
      );
    }
    
    // Fallback: ถ้ามีรูปภาพจริง
    return Image.asset(
      icon,
      width: 28,
      height: 28,
      errorBuilder: (context, error, stackTrace) {
        return const Icon(
          Icons.login,
          size: 28,
          color: Color(0xFF5DBFBB),
        );
      },
    );
  }
}